Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419395;
	b=WBcdJW1Lqwixhtor2Z+1K1FG+eGqoIiEp6uHUN9vyMCS/jnmXjJqRZ6ZJJ4Hf0aAADWf
	 ZNDBo4Hp0jvhsnvoVfTcYazdeRrjn1J/CjAzUQ4raPjKndzE5dqJlS1NsVB0QEd2z49LT
	 ZIHW8zC1xNj14KBgAxpZM4pfsN485Zujfs/vDpUJGA00UVxLvoq+CBvK7/vAbBNPcLo2D
	 k0EmhFBcSKox60zbsZSsCqcd/EyT3qkOV1Un/QTzemFpMPtwjLd2dzzNx6dgwhltcT/Pw
	 LM7nf8lmgSsVKVbfSUPDa0JgS3XCZ6XHlxdc8RHXJGQEcXn9S64skqzfxUgPyIsWbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
	b=3RJeT3BXmjB+fr74NIpkqVG548YEJXZfEpCdjLniwT5lbu/gvocu+PZpCMhFTN+lPQL3
	 aWxMuV5HJneCpc5M4G5Q+S6L2sntKAqp6w1E4alD9vxzgVwjpOl+nUrNYIB1arNOUnCbw
	 YH10Ck6f9nXXKaIGPA086wm44ZO8KhlQfyEdkyKtJWdLVVYTWcqdvQ6nOd6wkFg8OODRr
	 R8fq0p56oEcRhoXaWgLWxxblllhEMqfITJfGCD7/d/gayLCXQ/iu3k7G1BLy8ldoP0zXI
	 BwZ6p9hXlY4H6xDKAKSm2m8Rov/b5iZlLdqmuoDgzGKoYMld0IH7Uke19YuPwPwrF8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vecqr33P;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051CF606A33F
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 21:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051CF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vecqr33P
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so9879515e9.3
        for <mptcp@lists.linux.dev>; Fri, 04 Dec 2026 13:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419393; x=1797024193; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
        b=vecqr33PCkK8XIH7MTc98pkWks3c7KsNNHpJHlKKOuaW5t1LgyQIsSD7vgF9/k/DkF
         R+pDQsaEfxnOeSedq77LaiRqB9hXSB2vhIMbVWzBV1WP5tgfcf4VKeVWvQT8ldjx2/+B
         MjLoDxSe3dNwoRqRN9HDvTFbhMJz48IOrE1clh10SNaVoCJ0ag5zEEZCnXWPz5zZETA2
         3+dAXakxgdqRNIYfNWnFhnwZ9HGG0itShhE8FZxL34fVJEXpcu6JmLq4zoqOsWWCgNgp
         UsPFNe9TJTnw65hhE/RhpOOei8qqKR8YEL+fBFEhLTMTm2N7+d8DK+426gaald/mpR0O
         uIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419393; x=1797024193;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xDSB4a6OVN7MA1jUOAUsREdRok+Z/Dikmcd3dUg+f8=;
        b=xuMhvpE6prgNsZ3KfcEUS4gT5zz2LKFovnTpxFYiBKC9WNgfMFtpdmD6P4ytvM9yvW
         uAd0/foMEoEh8GAJaLony+ZYCcb9h+PEkAoyNGaLL9oQWbTjOpQD9YgTD3NHpa9xqFvN
         iPcoEXqhe6c+EwIo4opJfKlz03H3pEHEQTnuKhDwxq3wV8FyXMXbHF6yrfpP3LIkI4QL
         qDKZJBTOlWvPgg0ZhPnxPW4fg9VKNMEoMqBP8Cn8xi6kf6OTT3wV6urQR8pm7q3tPesS
         GJs2gRd7QXzObv3NaofXvVwOwRMLpHuiBN2r4q6qlEeqjjghhlXPfvgt/x6loUjbcsZi
         Gn1Q==
X-Forwarded-Encrypted: i=1; AL+hErGq1M2LNjvQdwI+XxOjM7EckYr7B6xFpjah5C466iK2/MAv4e1Mq76GJDAXIRvIYUp/AlKVZw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9cRzDETcGxDj9GKsk5PpQMp4+HNZsV2zMoXwcohFyokkEB59Cu
	Cs4PYkaujMncS4Bh14YdjazuUfIM75Cb+uV+h8NIcmEb31LkibTIK3Y+
X-Gm-Gg: AZFdTZdKHffp7c0+e0KzJsXHEHctuOT0+r+FJJi1w0AT4zoEkLFExG8WO8VjMLyzzuw
	YVRD2C5HuCZE/c87RNEcAaYip3xdfrGHnQNFZoIDQdU47W4ErUYHYZHSFeuXgDJr+7ajME3S4PO
	r99dnm/GMkJFrSXi/l+xBW1IELjsdfA7tkm1w6A2/Hewe/OmahG97sfV8liYlEIuCtz0py+4CDm
	M6DNe+S3al+DzFxpVnZ6c0bSea+zGvWe/4bMhorpB4osJVwUJ5ZWBRnyAzRnt44vVIkxJBMTcs+
	DPTTfuGVkjvw3i4qDbna162iZLprf3LdEmew3GH3Br3CcZJCAs4z9U8pyHEQDSJ9Ah5m15ZTX1/
	jYYvkMDfUHiRjUS4GNjR6B02yjTT99qCcKj/XMF/MZVZm5CfflYipy9GUtsA4d4yLfD7TLK4+k/
	k1eY5WAaaQs1vnDP08sKXOaGQmLrvRJXQJY/vnU1sY8BsQKHAloFgYLSOau6QRuJcV3fAnTmRDe
	wju7W/56FVwLS99uAhUG72cuvzijxefMBANipnz/iYzLlto6GUikIBhd5734kbj5v5ykXcGWmSu
	i29EC+f3rNyC7O5hb+KQYSOa5yJxReYCIz3LX1KjXg8mU7+EsWxb2/dAbMO7XI/d
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr58103275e9.20.1796419393201;
        Fri, 04 Dec 2026 13:23:13 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1690444sm7457795e9.0.2026.12.04.13.23.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:23:12 -0800 (PST)
Date: Fri, 4 Dec 2026 21:23:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Horman <horms@kernel.org>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, "David
 S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Matthieu Baerts <matttbe@kernel.org>, Mat
 Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, David
 Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, Stanislav
 Fomichev <sdf@fomichev.me>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, mptcp@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org, Xuanqiang Luo
 <luoxuanqiang@kylinos.cn>
Subject: Re: [PATCH net-next v1 0/6] net: avoid stack canaries in TCP/IPv4
 fast paths
Message-ID: <20261204212310.6be06d4e@pumpkin>
In-Reply-To: <20261204170246.GA192805@horms.kernel.org>
References: <20261124130631.1886963-1-xuanqiang.luo@linux.dev>
	<20261126102058.1fecf50f@pumpkin>
	<bffee809-2992-40eb-97c7-72d919de0aed@linux.dev>
	<20261127104100.3c915088@pumpkin>
	<20261204170246.GA192805@horms.kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 17:02:46 +0000
Simon Horman <horms@kernel.org> wrote:

> On Fri, Nov 27, 2026 at 10:41:00AM +0000, David Laight wrote:
> > On Fri, 27 Nov 2026 15:33:15 +0900
> > Xuanqiang Luo <xuanqiang.luo@linux.dev> wrote:
> >   
> > > On 2026/11/26 at 19:20 David Laight wrote:  
> > > > On Tue, 24 Nov 2026 22:06:25 +0900
> > > > Xuanqiang Luo <xuanqiang.luo@linux.dev> wrote:
> > > >     
> > > >> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> > > >>
> > > >> With CONFIG_STACKPROTECTOR_STRONG=y, a function that has a local array or
> > > >> passes the address of one of its locals to another function needs a stack
> > > >> canary. The canary is set up and checked on every call, also when the
> > > >> local is only used on a path that almost never runs.
> > > >>
> > > >> This series removes the canary from functions of the TCP/IPv4 fast paths,
> > > >> by returning results by value, by using storage that is not on the stack,
> > > >> or by not calling a function that has nothing to do.
> > > >>
> > > >> Patch 1 returns the two mptcp_space() values in a structure, so that
> > > >> __tcp_select_window() no longer needs a canary.    
> > > > 
> > > > While all (I think) architectures can return a big integer in two
> > > > registers (dx:ax on x86), not all ABI do the same for small structures.
> > > > For those architectures returning a struct by value is implemented by
> > > > passing the address of a hidden on stack structure.
> > > > So code generation may be worse than passing the values by reference.
> > > > I can't remember the list of architectures, mostly old ones - but not
> > > > 32bit x86 because the compiler option was set when regparm=3 was added
> > > > for 2.6.
> > > > (Note that this is different from passing small structures by value.)
> > > > 
> > > > David    
> > > 
> > > Hi David,
> > > 
> > > Good point! thanks for bringing that up.
> > > 
> > > The small-struct-by-value pattern in patches 1 and 4 follows the same
> > > approach Eric used in commit 7a4cd71fa451 ("net: add
> > > vlan_get_protocol_offset_inline() helper"), which returns a 2-field
> > > struct vlan_type_depth to avoid stack canaries in callers.
> > > 
> > > I did note the 8-byte struct ABI distinction you mentioned:
> > > - On the main 64-bit targets (x86_64, arm64, riscv64, ppc64le, loongarch64)
> > >    as well as 32-bit x86 (with -mregparm=3 / reg-struct-return), both
> > >    8-byte structs (struct mptcp_space_info and struct skb_coalesce_res) are
> > >    returned in registers and the stack canaries are dropped cleanly.
> > > - On ABIs that return structs (> 4 bytes on 32-bit ARM EABI, or any struct
> > >    on s390x) via a hidden stack buffer, it indeed falls back to a hidden
> > >    pointer. Even there, the callers previously passed *two* pointers to
> > >    locals (&space/&full_space in patch 1, &fragstolen/&delta_truesize in
> > >    patch 4), so passing one hidden 8-byte return slot should not be worse
> > >    than before, while keeping the code cleaner and type-safe.  
> > 
> > There might be a subtle difference in the function itself.
> > I think the result structure gets allocated on stack and then a memcpy()
> > used to copy that to the caller's buffer during the function return.
> > That may, or may not, be faster.
> >   
> > > 
> > > That said, if maintainers prefer packing the two fields into a u64 so that
> > > even 32-bit ARM / s390x return them in registers, I'd be happy to change
> > > patches 1 and 4 to do that in v2.  
> > 
> > That is horrid ... and you'd need to use a u128 on 64bit.
> > It really is a shame that C doesn't have a syntax for returning 2 integers
> > even though pretty much all ABI have always supported it.  
> 
> I think this patch-set takes the right approach.

Quite likely - but it ought to have been mentioned.

David

> 
> For the series:
> 
> Reviewed-by: Simon Horman <horms@kernel.org>
> 

