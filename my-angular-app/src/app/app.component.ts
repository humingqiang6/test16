import { Component, OnInit } from '@angular/core';
import { DataFetchingService, DataItem } from './data-fetching-service';

@Component({
  selector: 'app-root',
  template: `
    <h1>Angular HTTP Service Example</h1>
    <ul>
      <li *ngFor="let item of data">{{ item.name }}</li>
    </ul>
  `,
  styles: []
})
export class AppComponent implements OnInit {
  title = 'my-angular-app';
  data: DataItem[] = [];

  constructor(private dataService: DataFetchingService) {}

  ngOnInit(): void {
    this.dataService.getData().subscribe({
      next: (data) => {
        this.data = data;
      },
      error: (err) => {
        console.error('Error fetching data:', err);
      }
    });
  }
}