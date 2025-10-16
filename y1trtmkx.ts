import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class HttpDataService {
  private apiUrl: string = '';

  constructor(private http: HttpClient) {}

  /**
   * Configure the base API URL
   */
  configureApiUrl(url: string): void {
    this.apiUrl = url;
  }

  /**
   * Perform GET request
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Perform POST request
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.post<T>(url, data);
  }

  /**
   * Perform PUT request
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.put<T>(url, data);
  }

  /**
   * Perform DELETE request
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}