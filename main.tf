resource "google_eventarc_trigger" "trigger" {
  name = "eventarc-trigger"
}

resource "google_project_iam_member" "eventarc_sa" {
  project = "demo-project"
  role    = "roles/eventarc.eventReceiver"
  member  = "serviceAccount:eventarc@demo-project.iam.gserviceaccount.com"
}


resource "google_pubsub_topic" "events" {
  name = "events-topic"
}

