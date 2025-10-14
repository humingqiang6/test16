// This file simulates an Angular HTTP service using TypeScript.
// In a real Angular project, this would be decorated with @Injectable and use Angular's HttpClient.

interface DataItem {
  id: number;
  name: string;
}

class RandomHttpService {
  private baseUrl = 'https://jsonplaceholder.typicode.com';

  // Simulates Angular's HttpClient.get
  async getData(): Promise<DataItem[]> {
    const response = await fetch(`${this.baseUrl}/users`);
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    return await response.json() as DataItem[];
  }

  // Saves data to a local property, simulating state management
  async fetchDataAndSave(): Promise<void> {
    try {
      const data = await this.getData();
      console.log('Data fetched and saved:', data);
      // In Angular, you would use a state management library or component property here.
    } catch (error) {
      console.error('Error fetching data:', error);
    }
  }
}

// Example usage
const httpService = new RandomHttpService();
httpService.fetchDataAndSave();