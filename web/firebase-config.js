// Placeholder Firebase config. Replace with your actual config for web.
// This file is referenced by web/index.html

window.firebaseConfig = {
  apiKey: "",
  authDomain: "",
  databaseURL: "",
  projectId: "",
  storageBucket: "",
  messagingSenderId: "",
  appId: ""
};

if (typeof firebase !== 'undefined' && firebase.initializeApp) {
  try {
    firebase.initializeApp(window.firebaseConfig);
  } catch (e) {
    // ignore duplicate init
  }
}
