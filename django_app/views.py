from django.shortcuts import render

def example_view(request):
    context = {
        'message': 'Hello from the Django view!'
    }
    return render(request, 'example_template.html', context)
