include "root" {
    path = find_in_parent_folders("terragrunt.hcl")
}

terraform {
    source = "../../modules/vpc"
}

inputs = {
    env = "production"
    vpc_cidr_block = "10.0.0.0/16"
}