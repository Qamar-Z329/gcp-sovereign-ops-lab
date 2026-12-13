resource "google_monitoring_alert_policy" "high_cpu_alert" {
  project      = var.project_id
  display_name = "${var.name_prefix}-high-cpu-policy"
  combiner     = "OR"

  conditions {
    display_name = "VM CPU utilization above 80%"

    condition_threshold {
      filter     = "metric.type=\"compute.googleapis.com/instance/cpu/utilization\" AND resource.type=\"gce_instance\""
      duration   = "300s"
      comparison = "COMPARISON_GT"

      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MEAN"
      }

      trigger {
        count = 1
      }
    }
  }

  alert_strategy {
    auto_close = "1800s"
  }
}