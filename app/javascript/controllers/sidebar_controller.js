import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="sidebar"
export default class extends Controller {
  connect() {
  }

  showProfileDetails(event) {
   const profileDetails = document.querySelector("#profile-details");
   profileDetails.classList.remove("hidden");
  }

  hideProfileDetails(event){
    const profileDetails = document.querySelector("#profile-details");
    profileDetails.classList.add("hidden");
  }

}
