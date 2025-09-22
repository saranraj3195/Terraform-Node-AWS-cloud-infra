provider "aws" {
  region = var.region
}

resource "aws_instance" "node_app" {
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2
  instance_type = "t2.micro"
  key_name      = "my-key"

  user_data = <<-EOF
              #!/bin/bash
              curl -sL https://rpm.nodesource.com/setup_18.x | bash -
              yum install -y nodejs git
              cd /home/ec2-user
              git clone https://github.com/my-org/my-node-app.git
              cd my-node-app
              npm install
              nohup npm start &
              EOF

  tags = { Name = "NodeAppServer" }
}
