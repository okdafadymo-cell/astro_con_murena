importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyDSTg0WzTM2yWzTYSE8Srq89kxOrirbDjs',
  authDomain: 'astro-con-murena.firebaseapp.com',
  projectId: 'astro-con-murena',
  storageBucket: 'astro-con-murena.firebasestorage.app',
  messagingSenderId: '190178528465',
  appId: '1:190178528465:web:7837ef0e2e2e7f55bf09f0',
  measurementId: 'G-WK7900XZD4',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('Background Message:', payload);
  const { title, body } = payload.notification || {};
  if (!title && !body) return;
  self.registration.showNotification(title ?? 'Astro Con Murena', {
    body: body ?? '',
  });
});

