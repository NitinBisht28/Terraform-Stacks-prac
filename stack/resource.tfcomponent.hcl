
component "ecs"{
    source = "../ecs"

    providers = {
      aws = provider.aws.my
    }
}

component "vpc" {
    source ="../vpc"

    providers = {
      aws = provider.aws.my
    }
}