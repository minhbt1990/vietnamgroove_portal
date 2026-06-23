{% for index, project in projects %}
    {% include 'indexnew/mobile/_block_feature_project' with ["project" : project, "index" : index] %}
{% endfor %}