# Pruebas de aceptacion de la fase 1. El proveedor se simula y los data sources
# se sobreescriben: no se requieren credenciales ni acceso de red.

mock_provider "aws" {
  mock_data "aws_caller_identity" {
    defaults = {
      account_id = "123456789012"
      arn        = "arn:aws:iam::123456789012:user/test"
      user_id    = "AIDATEST"
    }
  }

  mock_data "aws_region" {
    defaults = {
      name        = "us-east-1"
      description = "US East (N. Virginia)"
    }
  }

  mock_data "aws_availability_zones" {
    defaults = {
      id      = "us-east-1"
      names   = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az3"]
    }
  }
}

variables {
  expected_account_id              = "123456789012"
  expected_region                  = "us-east-1"
  required_availability_zone_count = 2
}

run "p1-acepta-contexto-esperado" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition     = terraform_data.environment_guard.input.account_id == "123456789012"
    error_message = "El baseline debe conservar la cuenta verificada en su input."
  }

  assert {
    condition     = terraform_data.environment_guard.input.region == "us-east-1"
    error_message = "El baseline debe conservar la region verificada en su input."
  }

  assert {
    condition = (
      jsonencode(terraform_data.environment_guard.input.availability_zones) ==
      jsonencode(["us-east-1a", "us-east-1b", "us-east-1c"])
    )
    error_message = "El baseline debe exponer las tres zonas disponibles sin perder su orden."
  }
}

run "p1-rechaza-cuenta-distinta" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_caller_identity.current
    values = {
      account_id = "222222222222"
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-rechaza-region-distinta" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_region.current
    values = {
      name = "eu-west-1"
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-rechaza-zonas-insuficientes" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names = ["us-east-1a"]
    }
  }

  expect_failures = [
    terraform_data.environment_guard
  ]
}

run "p1-replan-sin-cambios" {
  command   = apply
  state_key = "baseline-replan"

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition     = terraform_data.environment_guard.output.account_id == "123456789012"
    error_message = "El baseline aplicado debe conservar la cuenta en su salida persistida."
  }
}

run "p1-replan-sin-cambios-verifica-plan" {
  command   = plan
  state_key = "baseline-replan"

  module {
    source = "../../modules/baseline"
  }

  assert {
    condition = (
      terraform_data.environment_guard.output.account_id == "123456789012" &&
      terraform_data.environment_guard.output.region == "us-east-1" &&
      length(terraform_data.environment_guard.output.availability_zones) == 3
    )
    error_message = "Con el mismo contexto, el nuevo plan debe conservar el estado del baseline sin cambios."
  }
}