Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712377;
	b=jhYUxgKT5skARsntKkqHyBsTYZJdhL4MwUXaidXT6Kc5JMUFkGwD72ys1sWKI/BZjSFq
	 M14YXXcDqgOZ4FUodvv9RdKaA0DcggNviTwqAkxGhx/Fz8jeQq255HhcusXvEaj5Qetwu
	 lq1E1b4OfQ8jYeYkO/h3DCyFBZgQxgK2eTFJ9ltAL6Le43c+ZTkT15PXJWXCXrqo8aOHC
	 TcluDmVNxNHH5C/oXCmeVKl/XKmNbjUkCjFU2qxaZ8XUxfq3SP4cPFu/P/eXSxNWiK5V7
	 KwRJvOtWr/TAhLYDRx5JfujCzXDTmZHIv5MMbmgDHkUqm8bj0KrVO7rJpKnAFVBPK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712377;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OoyM535jsQbZM99zD0SVJ6iYFJLswsWwaP7ul8irzRI=;
	b=FCGr4FpFkQ9hrEswxpG0DjgcCOwc7BCnuN82HNe0Iylwx30fli7mH+GahhY2nx9bsIez
	 QOMaW114kuRujx2TIZTE/6SS6KSNT5GWoNmk2Fc98w9J6NNvXnFUId5pIc8SGl6cbd48M
	 fsK3M0ZXQqzhUT4l2wjbMulfbbj7OCsiretnfikyJUKqH6GlFJtoYg96zYJcYtEO0uZuK
	 LFXC9tTrK0SC6TDChzjdR4Hs+n41na2LYP8RAmtYKNB4SPj8kvYEIL06h4X34abSZ9z51
	 IIkYW+4+LkyZYCKA7Lp+/D0acR+UdsSBJrJMEA5G2+8c6bWUYPy9ZPgYKoZ3YliMEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJBzPPdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6ED606A31F;
	Thu, 31 Dec 2026 10:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJBzPPdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1351F000DA;
	Thu, 31 Dec 2026 10:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712377;
	bh=OoyM535jsQbZM99zD0SVJ6iYFJLswsWwaP7ul8irzRI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FJBzPPdLrnFhER0EUK47YrsMd31T529WrZl3iXZyuGxnDghUDJthWDFKUhUzGcL23
	 E/bqCys35U8NmP1UXNLaYXt7bMevus/CpKJTBxwjYfIcz7JutpANVIx7yuioQX0b8k
	 wYp2YBtQeqdCaorTTQhEiGJqhvY6HOCn0l++yfmT4hxa/KgWKJyfdcKHM9Ob/qdV+Y
	 GucRVK27HFyd19db05ojg0EzIOBpfmOrEebz/Li2L2L7H9IeRrGO8/esnBKH0k6kYK
	 gTG+XLnmd4QOBjTsP9KZmVT5to4+eFc+GYHz1D//W27w6dcTAs/VBjrMc90lYiBGF7
	 FTFcFJtHBd8HQ==
Message-ID: <48ec78a0-04ba-48ff-b6fa-e548bd20c191@kernel.org>
Date: Thu, 31 Dec 2026 11:19:31 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net 00/11] mptcp: misc fixes for v7.5-rc1
Content-Language: fr
To: netdev@vger.kernel.org
Cc: Geliang Tang <geliang@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>,
 mptcp@lists.linux.dev, stable@vger.kernel.org,
 Quanye Yang <quanyeyang@proton.me>, Mat Martineau <martineau@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 30/12/2026 00:28, Matthieu Baerts (NGI0) wrote:
> Here are some unrelated fixes for v7.5-rc1 (or newer):
> 
> - Patch 1: reset MP_JOIN subflows established with a crossed SYN, as the
>   HMAC of the peer has never been checked. A fix for v5.7.
> 
> - Patch 2: fix corrupted data with MSG_PEEK after a partly peeked skb. A
>   fix for a fix introduced in v6.18 and backported to v6.6.
> 
> - Patches 3-4: avoid a fallback, a warning, or a reset with subflows in
>   the join list. Fixes for a fix introduced in v6.4, backported to v6.1.
> 
> - Patches 5-6: close the subflows from the join list, instead of leaking
>   or forgetting them. Fixes for v5.17, backported to v5.15.
> 
> - Patch 7: detach the MP_JOIN subflows refused when closing the socket,
>   to avoid a use-after-free. A fix for v6.19.
> 
> - Patch 8: drop the data without mapping when resetting a subflow. A fix
>   for a fix introduced in v6.12 and backported to v5.10.
> 
> - Patch 9: userspace PM: keep refusing MP_JOINs when there is no daemon.
>   A fix for a fix introduced in v6.4 and backported to v6.1.
> 
> - Patches 10-11: userspace PM: limit the number of accepted MP_JOINs,
>   and avoid a warning after a disconnect. Fixes for v7.3.
TL;DR regarding the AI reviews: pointing at details or pre-existing
issues (I added notes to avoid that, but it didn't work) which are
already fixed on MPTCP tree (or mine).

So not blocking for me.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

