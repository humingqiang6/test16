import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Default API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @param options Optional request options
   * @returns Observable of the response
   */
  get<T>(endpoint: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param options Optional request options
   * @returns Observable of the response
   */
  post<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body, options);
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param options Optional request options
   * @returns Observable of the response
   */
  put<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body, options);
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @param options Optional request options
   * @returns Observable of the response
   */
  delete<T>(endpoint: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, options);
  }

  /**
   * PATCH request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param options Optional request options
   * @returns Observable of the response
   */
  patch<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.patch<T>(url, body, options);
  }
}