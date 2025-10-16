import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  avatar: string;
  bio: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" alt="Profile Avatar" class="avatar">
          <div class="user-info">
            <h2>{{ userProfile.firstName }} {{ userProfile.lastName }}</h2>
            <p class="email">{{ userProfile.email }}</p>
          </div>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{ userProfile.phone }}</span>
          </div>
          <div class="detail-item">
            <label>Address:</label>
            <span>{{ userProfile.address }}</span>
          </div>
          <div class="detail-item">
            <label>Bio:</label>
            <p class="bio">{{ userProfile.bio }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      width: 100%;
      max-width: 500px;
      padding: 20px;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: block;
      margin-bottom: 5px;
    }
    
    .detail-item span {
      color: #333;
    }
    
    .bio {
      color: #555;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications.'
  };

  constructor() { }

  ngOnInit(): void {
  }
}