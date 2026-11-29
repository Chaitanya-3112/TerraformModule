resource "aws_autoscaling_group" "my-asg" {
  desired_capacity     = 2
  max_size             = 5
  min_size             = 1
  vpc_zone_identifier  = 
  launch_configuration = aws_launch_configuration.asg.id

  tag {
    key                 = "my-asg"
    value               = "example-my-asg"
    propagate_at_launch = true
  }
}

resource "aws_launch_configuration" "asg" {
  name          = ""
  image_id      = ""
  instance_type = ""

  lifecycle {
    create_before_destroy = true
  }
} 

