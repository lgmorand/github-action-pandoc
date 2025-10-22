FROM pandoc/latex:3.7

RUN apk update\
    && apk add texlive-full\
    texlive-xetex\
    biber
        
ADD entrypoint.sh /entrypoint.sh
RUN ["chmod", "+x", "/entrypoint.sh"]
ENTRYPOINT ["/entrypoint.sh"]
