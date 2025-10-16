using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController933041 : ControllerBase
    {
        private readonly ILogger<RandomController933041> _logger;

        public RandomController933041(ILogger<RandomController933041> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from the sample API controller!",
                Timestamp = DateTime.UtcNow,
                Status = "Active"
            };

            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleData = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"This is sample item number {id}"
            };

            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            // In a real application, you would process the data and save it
            _logger.LogInformation("Received POST request with data");

            return CreatedAtAction(nameof(GetById), new { id = 999 }, new { id = 999, message = "Data created successfully" });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0 || data == null)
            {
                return BadRequest("Invalid ID or data");
            }

            // In a real application, you would update the existing data
            _logger.LogInformation($"Received PUT request for ID {id}");

            return Ok(new { id = id, message = "Data updated successfully" });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            // In a real application, you would delete the data
            _logger.LogInformation($"Received DELETE request for ID {id}");

            return Ok(new { message = "Data deleted successfully" });
        }
    }
}