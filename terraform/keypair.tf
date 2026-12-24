resource "aws_key_pair" "greengrid_key" {

  key_name = "${var.project_name}-key"

  public_key = file(
    pathexpand("~/.ssh/greengrid-key.pub")
  )

  tags = {
    Name = "${var.project_name}-ssh-key"
  }
}