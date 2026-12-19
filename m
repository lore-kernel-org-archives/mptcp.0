Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677604;
	b=dz+DNXQmH95qdOhm7OexElaK+UcSVsq4BbL0WRCsgSz7c6hUXT1prhifghtWmpP6+ZIv
	 8ommtS2zwz+asxpvrD9VpjmHJBa57CbflvTwRoTQ+SV7gMud9izJHYmLej6AasSGOx4YS
	 P342QzrahFfRZSV5cE1qJUw3kkB7gcZ0XkoMD8LJGshCxHNJl2evj0qgj6vRrzqkavraH
	 /p3w4TBpNiKdVzSISeVavmsulb8NUpVD0/K0KAELPaY9cMhyAlmcYEe7ysDk8qbJRwGSO
	 IKxc9GPgbp0UmSu7pnEykKopxxHtROcnCM7zYPjzWVI9kfBJXqDib5OBpJ0ofSsAvaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tSgL7I+Tk2iGBHlqOObWk7Q3FuCn576EzIwpxPoPrP8=;
	b=Gj0TP1BPt2MrSPMeK8/9RyUbAb6bVWcI3/C3vhJVzuY2k2tRrJots0vLYLybo1CLy/nE
	 E8ZFvUNGyo+PdnBqrzm7A73Sragjl3fG6TjO2kWuyVVgzFwYq37s1qOBhMSC0xFXIBuW4
	 KRUa5XLc1Eg5t64F2rHru0LKaJ+wBO7IBWAKKalzIrpsjjRCDP6kMMJjMkJVk764+pJRM
	 uyV2mKaOXj7Wo9f6VaGZlfA++0lrL65hbfz6jsjKJwZs2mz4TCR/f9hjI27qUh89IorF8
	 dVKz9hCGmlG1+5WuS28hQT3fJcAl3KnEz5tfPDYnTvwsVZbC1aoQAFRc1tYo2dLSwdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC6SJzlF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFA1606A32F
	for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 10:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC6SJzlF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2326638a12.1
        for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 02:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677602; cv=none;
        d=google.com; s=arc-20260327;
        b=ZqnlsWUHoRjN4Tuzf5ynUvaaulXpjO0bo0o7gQcDFIBYdUWcokYRkuaPtX5QJl8sAF
         Hnw8Ky4hNy1pTIEzGLWLg13bIswwuDIRgFeIw7tmM9awA8wudt6htWxbmAlmCTudhOZZ
         LmAag+dPrvqt5GsJT5eN0S4nWTQRpHiwCLymZLA+s0TZl3pIhgLg/W1Jv7kpjvtY8xXF
         6C414XZxmI4EX6NQNXewdtV8VxQOPN5cOJjjdA0DGA4wzLKJ2GAgbF0abfy1OYUKbwXv
         32bwlSNKmsrbW6LYAQUyUi1rru8bFBAyezwdvepD4HzZ+K/12F3X6oWvdr5U0vhzNlrm
         WH5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tSgL7I+Tk2iGBHlqOObWk7Q3FuCn576EzIwpxPoPrP8=;
        fh=KaHBYaIxLqqf+ULaeZ4NKNGN2ozQBm5mn7Ut0A5b6ig=;
        b=PaWKJQEFEpjM9OjjszU2Zr1yZnGfmUBvMtMrRM0CrOzaDhXt4uRzDqk+/qsJjxxS67
         INlFbIf6RoR7tGbTaM2IM2TuxgZA6y6nT9LXbAsSApWFpeRIs+vhq8lqIUNEfIpzwwMV
         AsZmX2sr595rlKgjtoNKMqcNjiislvU8++eavzi/ia2whasmOiCrMhk3cK/oVaPv4wqL
         GXU246G1nAUC0ZB3YSDok2XfNohImv6621p90tvXzQpkostYlq8jjgtgbTO/zWZeWiZU
         DQI05sutDQ1gUtAdtlq9zC/6qYdCbzeUM/nkeT9SJLRkjvDm3rRL3qf3baDlG/7hoVg9
         3KuA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677602; x=1798282402; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tSgL7I+Tk2iGBHlqOObWk7Q3FuCn576EzIwpxPoPrP8=;
        b=rC6SJzlFcZIx6Ws0krlTNOwmnfZLU4WjukrgbFJ6bQ91NHraIdqHtF4EeiIguh7XFF
         gZ854FBbE4JBPofnfqYGWgRUetI74mq6Fn72PxjCSVqK+BOSD0Y5ryg6kI2hUdYca8EV
         pMTkM0vxquuUX3rB56rIjjApvaqKaUunXFt6g8Gk6uX7eFgwnYt6ptOQuN4kaGfwtaje
         Z56Uv1yQUM6POGE3KV8SuhMYMAtxsOxq1HYUcKV5762CFdjAaErlf0pETIOWlVO9PBjy
         kNc94UBpYoX7SqkVh6RnN2dV8NzkeYnqq9jUyEjpaPuppVso+4lYK5hXgqAEi7yBjNft
         NADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677602; x=1798282402;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSgL7I+Tk2iGBHlqOObWk7Q3FuCn576EzIwpxPoPrP8=;
        b=rCbAGSrVp5jnzCaCHcLvBAZhX3s3hmc7V+cKqZdIIsXV0YktoxjlR5+E+PKLPKDEOF
         27EJ9shpoMWVTpSPQR9M00lPDIwG3huGpmI8XJ9WP+QT7RwAHCXDfSq/b9TA4IZZ6Phl
         u4ynS+w6NoSF8P+odUPiz2D3llOZcBWnJbsAbI48OsmX8yrrO/Fta0Ntezt5buiQI70t
         k4OxhAx6MLyHvducwyjFttI8DzrJmu/WhgQyxm7MnOs36Qh9k5zBRj52rhAbFWRj69ke
         HSX7tCOuPpEzjYMdQYi8gALPiA+eOKw8FyaxWBEXgLHvQas643Q/WomcVoqfgyxQRVvb
         gQ8Q==
X-Gm-Message-State: AB4q+uHtmlB5VXAO1LNKijq21xLMvhZjoRYWKn4ffA39lWkMgLvFiKwx
	WoSuhMfhu5XJacHkH0O1t1IwejoO1ZoNdIhPpFJ42Sj5L4P0tMwiJHmYEkLaCGA+9PTmcT/5R1K
	MUdllLyQu9RcHDJF5ZI95Mb3NSmnlgnUo+SXSaIdVGDbS
X-Gm-Gg: AZFdTZf7KegPhn3e9DiXvsbCWce8KK9hLUhf/hr9ROVSIgsu4ArOtpoaUxxdNpFcu0P
	C5YcovDwjpZTYICzc7GU95Q4rYIh+6J6N+V0bFr0yAOLRmhpoJJ6FAdDE0NXOAjk6pXLdza9xR+
	r03o1FfxS0T0+FVEzwtDt+wUKCqbqn2JRFtwY7b81r3vUF7MHVr9t8IvBLPQfAHsWGJP46nXcl7
	gT4cubB6SiYsawmtToiDMQsFYfBDMg+/WSHBvOTb7b2+fR8O6YJHNdlV7Dex7L50boY25ecfEGs
	O+9Hh87RKgZ+5U5VIrSgb0aOWrphtW/x0NbKClBRyK+msH+RM9MVhd85IdoQLCfks73VDcVFHVB
	ugdjL0s5szvgajQtEMOv/ZKxZXGg+RMxRAYEtRR1CLY1dE8ABH+WYBfm+2ae/lQ==
X-Received: by 2002:a05:6402:1e89:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6cdb43a8b44mr1511062a12.5.1797677601951; Sat, 19 Dec 2026
 02:53:21 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com> <1d9748e7e8a44c365de16234972b28698aaea143@linux.dev>
In-Reply-To: <1d9748e7e8a44c365de16234972b28698aaea143@linux.dev>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Sat, 19 Dec 2026 05:52:44 -0500
X-Gm-Features: Aa3M54qoFkoa-8KEMSCWl1t4KKZsylyBE7Pkc-yQnFlv_rUI00RBTl-BrZuOYfw
Message-ID: <CAHemDTstqmj4yFaRPtNaHhr2wSFWnEATZBY8hSgHVyCw+k7B-w@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
To: gang.yan@linux.dev
Cc: mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:18=E2=80=AFAM <gang.yan@linux.dev> wrote:
> However, I found that clearing icsk_ulp_data directly is not
> straightforward, because it is accessed by multiple MPTCP callback and
> protocol paths, not all of which use the same RCU synchronization and
> some of which assume that the context is always present.

Yes, that matches what happened. My first version, sent privately,
cleared icsk_ulp_data in the release paths. Matthieu found that it
crashed with a NULL dereference in subflow_data_ready() when a listener
was closed while the client was still adding subflows: the receive path
uses the listener's context under RCU, without the socket lock and
without a NULL check.

> Maybe a more general fix might require coordinating callback teardown, so=
cket
> and BH locking, and context reclamation, I guess. And this would result i=
n
> broader lifecycle changes and could be difficult to backport to stable.

Agreed. That is why this patch only touches the diag code.
icsk_ulp_ops is always reset, with the subflow lock held, before or at
the time the context is released, and subflow_get_info() already takes
that lock. So checking it there is enough for this reader and is simple
to backport. A general cleanup of the context lifetime would be a
separate and larger change.

Thanks for the review,
Matthew
