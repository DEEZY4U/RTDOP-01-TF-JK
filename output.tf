output "ec2_jenkins_connection" {
    value = module.ec2-jenkins.ssh_connection_string_for_ec2
}