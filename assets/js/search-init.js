// Live search over /search.json (loaded with defer, after simple-jekyll-search).
SimpleJekyllSearch({
  searchInput: document.getElementById('search-input'),
  resultsContainer: document.getElementById('results-container'),
  json: '/search.json',
  searchResultTemplate: '<div class="dropdown-item m-2"><img class="search-result-img" src="{image}" alt="" /><a class="ml-2" href="{url}">{title}</a></div>'
});
