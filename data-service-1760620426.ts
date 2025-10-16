import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Add other properties as needed
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(`${this.apiUrl}/posts`);
  }

  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.apiUrl}/posts/${id}`);
  }

  createData(item: Omit<DataItem, 'id'>): Observable<DataItem> {
    return this.http.post<DataItem>(`${this.apiUrl}/posts`, item, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  updateData(id: number, item: DataItem): Observable<DataItem> {
    return this.http.put<DataItem>(`${this.apiUrl}/posts/${id}`, item, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.apiUrl}/posts/${id}`);
  }
}