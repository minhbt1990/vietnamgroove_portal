{% for index, project in projects %}
    {% include 'indexnew/_block_feature_project' with ["project" : project, "index" : index] %}
{% endfor %}