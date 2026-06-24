from rest_framework.views import APIView
from utils.response_utils import format_success_response


class StandardAPIView(APIView):
    """Base APIView to standardize success responses."""
    def standard_response(self, data, status_code):
        return format_success_response(data, status_code)