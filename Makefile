ephmeral-practice:
	docker build -t kiranpanchavati/ephmeral-practice docker-image-ephmeral-practice
	docker push kiranpanchavati/ephmeral-practice

multi-ports:
	docker build -t kiranpanchavati/multi-ports di-multi-ports
	docker push kiranpanchavati/multi-ports
