resource "google_compute_region_autoscaler" "autoscaler" {
  name   = google_compute_region_instance_group_manager.ig.name
  target = google_compute_region_instance_group_manager.ig.id
  autoscaling_policy {
    min_replicas    = var.min_replicas
    max_replicas    = var.max_replicas
    cooldown_period = 60

    cpu_utilization {
      target = var.cpu_target
    }
  }
}