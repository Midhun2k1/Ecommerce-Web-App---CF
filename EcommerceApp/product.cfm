<!--- <cfinclude  template="addressAction.cfm"> --->
<cfdump  var="#url#">
<cfinvoke  method="getCategories" component="component.component" returnVariable="getCat">
    <cfinvokeargument  name="subCatId"  value="#url.subid#">
</cfinvoke>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Product Listing Page</title>
        <link href="/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="/css/product.css">
    </head>
    <body>
        <cfinclude  template="/navbar.cfm">
        <div class="container mt-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1>Product Listing</h1>
<<<<<<< HEAD
                <div>
                <select class="form-control d-inline-block w-auto mr-2" id="filter">
                    <option>Filter by</option>
                    <option>Category 1</option>
                    <option>Category 2</option>
                </select>
                <select class="form-control d-inline-block w-auto" id="sort">
                    <option>Sort by</option>
                    <option>Price: Low to High</option>
                    <option>Price: High to Low</option>
=======
                <div class="d-flex">
                               
                <!--- <cfif structKeyExits(form, 'filterValue')>
                    <cfset val = form.filterValue>
                <cfelse>
                    <cfset val = 0>
                </ciff>

                <cfset val = structKeyExits(form, 'filterValue') ? form.filterValue : 0>

                <cfset val = val(form?.filterValue)> --->

                <select class="form-control d-inline-block w-auto mr-2" id="filter" name="filterValue">
                    <option value="3" class="filter"<!---  <cfif val EQ 3>selected</cfif> --->>Filter by</option>
                    <option value="0" class="filter">price < 2000</option>
                    <option value="1" class="filter">price > 2000</option>
                </select>

                <select class="form-control d-inline-block w-auto" id="sort" name="sortValue">
                    <option value="">Sort by</option>
                    <option value="ASC">Price: Low to High</option>
                    <option value="DESC">Price: High to Low</option>
>>>>>>> 149727b0b799c83644d98d2de68d0cf48fca979a
                </select>
                </div>
            </div>

<<<<<<< HEAD
            <div class="row" id="product-list">
                <!-- Example Product Card -->
                <div class="col-md-4 mb-4">
                    <div class="card">
                        <a href="/productDetails.cfm">
                            <img src="images/image.png" class="card-img-top" alt="Product 1">
                            <div class="card-body">
                            <h5 class="card-title">Product 1</h5>
                            <p class="card-text">$10.00</p>
                        </a>
                    </div>
                </div>
                </div>
                <!-- Add more product cards as needed -->
            </div>
        </div>
=======
                <!-- Product Card -->
            <div id="productsContainer" class="row my-3">
                <!-- Products will be appended here -->
            </div>
        </div>      
        <cfset totalPages = Ceiling(getCat[4] / 6) - 1>
>>>>>>> 149727b0b799c83644d98d2de68d0cf48fca979a
        <nav aria-label="Page navigation" class="mt-auto">
            <ul class="pagination justify-content-center">
            <cfoutput>
                <!--- <li class="page-item classPreviuos"><button type="button" class="page-link pageNo" value="<cfif structKeyExists(url,"page") AND url.page GT 0>#url.page-1#<cfelse>0</cfif>">Previous</button></li> --->
                <cfloop from="0" to="#totalPages#" index="i">
                    <li class="page-item classPages"><button type="button" class="page-link pageNo" value="#i#">#i#</button></li>
                </cfloop>
                <!--- <li class="page-item classNext"><button type='button' class="page-link pageNo" value="<cfif structKeyExists(url,"page") AND url.page LT totalPages>#url.page+1#<cfelseif structKeyExists(url,"page") AND url.page EQ totalPages>#i-1#<cfelse>#i-totalPages#</cfif>">Next</button></li> --->
            </cfoutput>
            </ul>
        </nav>
        <cfinclude  template="/footer.cfm">
        <script src="/js/jquery.min.js"></script>
        <script src="/js/product.js"></script>
    </body>
</html>
