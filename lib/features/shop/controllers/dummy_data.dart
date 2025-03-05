import '../../../routes/routes.dart';
import '../../../utils/constants/enums.dart';
import '../../../utils/constants/image_strings.dart';
import '../../personalization/models/address_model.dart';
import '../../personalization/models/user_model.dart';
import '../models/banner_model.dart';
import '../models/brand_category_model.dart';
import '../models/brand_model.dart';
import '../models/cart_item_model.dart';
import '../models/cart_model.dart';
import '../models/category_model.dart';
import '../models/order_model.dart';
import '../models/product_attribute_model.dart';
import '../models/product_category_model.dart';
import '../models/product_model.dart';
import '../models/product_review_model.dart';
import '../models/product_variation_model.dart';

class TDummyData {
  /// -- Banners
  static final List<BannerModel> banners = [
    BannerModel(
        imageUrl: TImages.banner1, targetScreen: TRoutes.order, active: false),
    BannerModel(
        imageUrl: TImages.banner2, targetScreen: TRoutes.cart, active: true),
    BannerModel(imageUrl: TImages.banner3,
        targetScreen: TRoutes.favourites,
        active: true),
    BannerModel(
        imageUrl: TImages.banner4, targetScreen: TRoutes.search, active: true),
    BannerModel(imageUrl: TImages.banner5,
        targetScreen: TRoutes.settings,
        active: true),
    BannerModel(imageUrl: TImages.banner6,
        targetScreen: TRoutes.userAddress,
        active: true),
    BannerModel(imageUrl: TImages.banner8,
        targetScreen: TRoutes.checkout,
        active: false),
  ];

  /// -- User
  static final UserModel user = UserModel(
    firstName: 'Syed Sheraz',
    lastName: 'Amjad',
    email: 'sherazamjad933@gmail.com',
    phoneNumber: '+923069275494',
    gender: 'Male',
    birth: '13-06-2003',
    profilePicture: TImages.user,
    addresses: [
      AddressModel(
        id: '1',
        name: 'Syed Sheraz Amjad',
        phoneNumber: '+923069275494',
        street: '10 A-Block',
        city: 'Lahore',
        state: 'Punjab',
        postalCode: '5400',
        country: 'Pakistan',
      ),
    ],
    username: '',
    id: '',
  );

  /// -- Cart
  static final CartModel cart = CartModel(
    cartId: '001',
    items: [
      CartItemModel(
        productId: '001',
        variationId: '1',
        quantity: 1,
        title: products[0].title,
        image: products[0].thumbnail,
        brandName: products[0].brand!.name,
        price: products[0].productVariations![0].price,
        selectedVariation: products[0].productVariations![0].attributeValues,
      ),
      CartItemModel(
        productId: '002',
        variationId: '',
        quantity: 1,
        title: products[1].title,
        image: products[1].thumbnail,
        brandName: products[1].brand!.name,
        price: products[1].price,
        selectedVariation: products[1].productVariations != null ? products[1]
            .productVariations![1].attributeValues : {},
      ),
    ],
  );

  /// -- Order
  static final List<OrderModel> orders = [
    OrderModel(
      id: 'CWT0012',
      status: OrderStatus.processing,
      items: cart.items,
      totalAmount: 265,
      orderDate: DateTime(2024, 09, 1),
      deliveryDate: DateTime(2024, 09, 9),
      shippingCost: 5,
      taxCost: 0.05,
    ),
  ];
  static final List<CategoryModel> categories = [
    CategoryModel(id: '1', image: TImages.clothIcon, name: 'Clothes', isFeatured: true),

    // Subcategories for Clothes
    CategoryModel(id: '16', image: TImages.clothIcon, name: 'Shirts', parentId: '1', isFeatured: false),
    CategoryModel(id: '17', image: TImages.clothIcon, name: 'Hoodies', parentId: '1', isFeatured: false),
    CategoryModel(id: '18', image: TImages.clothIcon, name: 'Tracksuits', parentId: '1', isFeatured: false),
    CategoryModel(id: '19', image: TImages.clothIcon, name: 'Casual Shirts', parentId: '1', isFeatured: false),
    CategoryModel(id: '20', image: TImages.clothIcon, name: 'T-Shirts', parentId: '1', isFeatured: false),
    CategoryModel(id: '21', image: TImages.clothIcon, name: 'Winter T-Shirts', parentId: '20', isFeatured: false),
    CategoryModel(id: '22', image: TImages.clothIcon, name: 'Summer T-Shirts', parentId: '20', isFeatured: false),
    CategoryModel(id: '23', image: TImages.clothIcon, name: 'More', parentId: '1', isFeatured: false),
  ];

  static final List<ProductCategoryModel> productCategories = [
    ProductCategoryModel(productId: '001', categoryId: '20'),
    ProductCategoryModel(productId: '002', categoryId: '20'),
    ProductCategoryModel(productId: '003', categoryId: '19'),
    ProductCategoryModel(productId: '004', categoryId: '19'),
    ProductCategoryModel(productId: '005', categoryId: '18'),
    ProductCategoryModel(productId: '006', categoryId: '18'),
    ProductCategoryModel(productId: '007', categoryId: '16'),
    ProductCategoryModel(productId: '008', categoryId: '16'),
    ProductCategoryModel(productId: '009', categoryId: '17'),
    ProductCategoryModel(productId: '010', categoryId: '17'),
  ];

  static final List<BrandModel> brands = [
    BrandModel(id: '1', image: TImages.nikeLogo, name: 'Nike', productsCount: 120, isFeatured: true),
    BrandModel(id: '2', image: TImages.adidasLogo, name: 'Adidas', productsCount: 95, isFeatured: true),
    BrandModel(id: '3', image: TImages.jordanLogo, name: 'Jordan', productsCount: 50, isFeatured: true),
    BrandModel(id: '4', image: TImages.pumaLogo, name: 'Puma', productsCount: 65, isFeatured: true),
    BrandModel(id: '5', image: TImages.zaraLogo, name: 'Under Armour', productsCount: 40, isFeatured: true),
    BrandModel(id: '6', image: TImages.zaraLogo, name: 'The North Face', productsCount: 36, isFeatured: false),
    BrandModel(id: '7', image: TImages.zaraLogo, name: 'Columbia', productsCount: 25, isFeatured: true),
    BrandModel(id: '8', image: TImages.zaraLogo, name: 'Patagonia', productsCount: 30, isFeatured: true),
    BrandModel(id: '9', image: TImages.zaraLogo, name: 'ZARA', productsCount: 45, isFeatured: true),
    BrandModel(id: '10', image: TImages.zaraLogo, name: 'H&M', productsCount: 50, isFeatured: true),
  ];
  static final List<BrandCategoryModel> brandCategory = [
    BrandCategoryModel(brandId: '1', categoryId: '20'),
    BrandCategoryModel(brandId: '2', categoryId: '20'),
    BrandCategoryModel(brandId: '3', categoryId: '17'),
    BrandCategoryModel(brandId: '4', categoryId: '17'),
    BrandCategoryModel(brandId: '5', categoryId: '18'),
    BrandCategoryModel(brandId: '6', categoryId: '18'),
    BrandCategoryModel(brandId: '7', categoryId: '19'),
    BrandCategoryModel(brandId: '8', categoryId: '19'),
    BrandCategoryModel(brandId: '9', categoryId: '16'),
    BrandCategoryModel(brandId: '10', categoryId: '16'),
  ];

  static final List<ProductModel> products = [
    ProductModel(
      id: '002',
      title: 'Blue T-shirt for all ages',
      stock: 15,
      price: 35,
      isFeatured: true,
      thumbnail: TImages.productImage69,
      description: 'This is a Product description for Blue Nike Sleeve less vest.',
      brand: BrandModel(id: '1', image: TImages.nikeLogo, name: 'Nike'),
      images: [TImages.productImage68, TImages.productImage69, TImages.productImage5],
      salePrice: 30,
      sku: 'ABR4568',
      categoryId: '20',
      productAttributes: [
        ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
        ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
      ],
      productType: ProductType.single.toString(),
    ),
    ProductModel(
      id: '003',
      title: 'Leather brown Jacket',
      stock: 15,
      price: 38000,
      isFeatured: false,
      thumbnail: TImages.productImage64,
      description: 'This is a Product description for Leather brown Jacket.',
      brand: BrandModel(id: '7', image: TImages.zaraLogo, name: 'Columbia'),
      images: [TImages.productImage64, TImages.productImage65, TImages.productImage66, TImages.productImage67],
      salePrice: 30,
      sku: 'ABR4568',
      categoryId: '19',
      productAttributes: [
        ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
        ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
      ],
      productType: ProductType.single.toString(),
    ),
    ProductModel(
      id: '004',
      title: '4 Color collar t-shirt dry fit',
      stock: 15,
      price: 135,
      isFeatured: false,
      thumbnail: TImages.productImage60,
      description: 'This is a Product description for 4 Color collar t-shirt dry fit.',
      brand: BrandModel(id: '9', image: TImages.zaraLogo, name: 'ZARA'),
      images: [TImages.productImage60, TImages.productImage61, TImages.productImage62, TImages.productImage63],
      salePrice: 30,
      sku: 'ABR4568',
      categoryId: '16',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Red', 'Yellow', 'Green', 'Blue']),
        ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            stock: 34,
            price: 134,
            salePrice: 122.6,
            image: TImages.productImage60,
            description: 'This is a Product description for 4 Color collar t-shirt dry fit',
            attributeValues: {'Color': 'Red', 'Size': 'EU 34'}),
        ProductVariationModel(
            id: '2', stock: 15, price: 132, image: TImages.productImage60, attributeValues: {'Color': 'Red', 'Size': 'EU 32'}),
        ProductVariationModel(
            id: '3', stock: 0, price: 234, image: TImages.productImage61, attributeValues: {'Color': 'Yellow', 'Size': 'EU 34'}),
        ProductVariationModel(
            id: '4', stock: 222, price: 232, image: TImages.productImage61,  attributeValues: {'Color': 'Yellow', 'Size': 'EU 32'}),
        ProductVariationModel(
            id: '5', stock: 0, price: 334, image: TImages.productImage62, attributeValues: {'Color': 'Green', 'Size': 'EU 34'}),
        ProductVariationModel(
            id: '6', stock: 11, price: 332, image: TImages.productImage62, attributeValues: {'Color': 'Green', 'Size': 'EU 30'}),
        ProductVariationModel(
            id: '7', stock: 0, price: 334, image: TImages.productImage63, attributeValues: {'Color': 'Blue', 'Size': 'EU 30'}),
        ProductVariationModel(
            id: '8', stock: 11, price: 332, image: TImages.productImage63, attributeValues: {'Color': 'Blue', 'Size': 'EU 34'}),
      ],
      productType: ProductType.variable.toString(),
    ),
  ];

            /// -- Sorting Filters for search
  static final sortingFilters = [
    SortFilterModel(id: '1', name: 'Name'),
    SortFilterModel(id: '2', name: 'Lowest Price'),
    SortFilterModel(id: '3', name: 'Most Popular'),
    SortFilterModel(id: '4', name: 'Highest Price'),
    SortFilterModel(id: '5', name: 'Newest'),
    SortFilterModel(id: '6', name: 'Most Suitable'),
  ];

  /// -- Product Reviews
  static final List<ProductReviewModel> productReviews = [
    ProductReviewModel(
      id: '01',
      userId: '001',
      userName: 'Syed Sheraz Amjad',
      rating: 4.5,
      timestamp: DateTime.now(),
      companyTimestamp: DateTime.now(),
      userImageUrl: TImages.userProfileImage2,
      comment: 'The user interface of the app is quite intuitive. I was able to navigate and make purchases seamlessly. Great job!',
      companyComment:
      'Thank you for your kind words, John! We are delighted to hear about your smooth experience with the app. We always strive to offer an intuitive interface for our users. Stay tuned for more updates!',
    ),
    ProductReviewModel(
      id: '02',
      userId: '002',
      userName: 'Saqib Aqeel',
      rating: 3.5,
      timestamp: DateTime.now(),
      companyTimestamp: DateTime.now(),
      userImageUrl: TImages.userProfileImage1,
      comment:
      'I am genuinely impressed with the app design and the variety of products available. The filter and sort features have made shopping so much easier for me!',
      companyComment:
      'Thank you so much, Sophia! We are thrilled to hear you are enjoying the app and finding the features useful. Our goal is to make your shopping experience as efficient and pleasant as possible. Keep exploring, and happy shopping!',
    ),
    ProductReviewModel(
      id: '03',
      userId: '003',
      userName: 'Faheel Butt',
      rating: 5,
      timestamp: DateTime.now(),
      companyTimestamp: DateTime.now(),
      userImageUrl: TImages.userProfileImage3,
      comment: 'The app is pretty fast, and the product recommendations are on point! I would love to see more features in the future.',
      companyComment:
      'Thanks for the feedback, Alex! We are thrilled to hear you enjoyed the speed and recommendations. We are constantly working on introducing new features, so keep an eye out for the next update!',
    ),
  ];
}

  class SortFilterModel {
  String id;
  String name;

  SortFilterModel({required this.id, required this.name});
}
