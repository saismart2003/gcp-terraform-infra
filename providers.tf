provider "google" {
    credentials = file("key.json")
    project = "akhand-project"
  
}