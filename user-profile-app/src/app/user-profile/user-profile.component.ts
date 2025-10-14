import { Component } from '@angular/core';

export interface UserProfile {
  name: string;
  email: string;
  role: string;
  avatarUrl?: string;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  template: `
    <div class="profile-card">
      <img *ngIf="user.avatarUrl" [src]="user.avatarUrl" [alt]="user.name" class="avatar">
      <h2>{{ user.name }}</h2>
      <p>Email: {{ user.email }}</p>
      <p>Role: {{ user.role }}</p>
    </div>
  `,
  styles: [`
    .profile-card {
      border: 1px solid #ddd;
      padding: 16px;
      border-radius: 8px;
      max-width: 300px;
      text-align: center;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
    }
  `]
})
export class UserProfileComponent {
  user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    role: 'Admin',
    avatarUrl: 'https://via.placeholder.com/80'
  };
}