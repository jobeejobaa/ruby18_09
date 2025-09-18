require 'rubygems'
require 'nokogiri'  
require 'open-uri'

page = Nokogiri::HTML(URI.open('https://coinmarketcap.com/all/views/all/'))


all_crypto_name = page.xpath('//table//tbody//tr//td[contains(@class, "name")]/a/text()')

all_crypto_price = page.xpath('//table/tbody/tr/td[contains(@class, "price")]/div/span/text()').map{|x| x.text[1...-1].tr(",","")}

cryptos = []

all_crypto_name.each_with_index do |name, index| 
  crypto_name = name.text.strip
  crypto_price = all_crypto_price[index]
  cryptos << { crypto_name => crypto_price }
end

puts cryptos
