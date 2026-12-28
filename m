Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481757;
	b=WrxSx2fkvQUmNwhGfIGOt3SIzndlv/Z5yfq3vaFl8TBQjlr5cSepvmW425UbmKL4FHQt
	 53ytTHlyER9R8KGFC/NXpxpEFQmTzvWvJ5EBUanFXzjRHLmYU4hCvneXHFr9Jy2peA0HN
	 y+E0CCNJZeGV/FXH5yi2tGHq2PXHLKowZ/M+mZ4ocRUtHoJfNPgMhifacuNwRYXejgdVG
	 KeXs1/XnZ6TPP8OR+kZmE3HWywNwLpiJIpg3bA5ZOGwFSt13pnJaCPY/8XTKS2sRxq3TM
	 i3xwwg4Obp0x2I3x1btzSD5Ob4azDIACH9pgEpzZAi165Y5yWFp5m3Eudd3C65N3oVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481757;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yYnm/q42k5vG4KubpqRRltB9Z3Zy8JuMm3wi3GUWitE=;
	b=Z6kiPyUIsL2AbJ9XNbrVGPkkicvpbZ0xzy88AYKUdt6yh9zWCQODhLGyY82xpdq6WfDt
	 Kc/dZHeUpwdLOkR/yFeyHlTCj/bfbjxpv0kd5u98leOZu2L4bUMoOuW+QSRWjnCZbiRzI
	 lJb+RAPMnGXuY2EhWJ/fYBiCbBkoZiAN4NR0T8tFs5YihhZfRnZUM7SUfW6hvy7yO/9w7
	 OG/uyG5j0MM7bW2pizWvndDo9DnUSHxWBmX9LCXVBMrsEegzV5xpMZot/DCfZfDjXKKz3
	 qPKEiBG+0ROhYBAWUXCjx9FY0vGD93eU8McryEC/Be/+lkPi9jkxeCGU0NNRBAckTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M51+qmLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BBD606A31F;
	Mon, 28 Dec 2026 18:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M51+qmLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9DC1F000DA;
	Mon, 28 Dec 2026 18:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481756;
	bh=yYnm/q42k5vG4KubpqRRltB9Z3Zy8JuMm3wi3GUWitE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M51+qmLpFPYo6p89rDl5iu7hSWTpvJ02HWCKqCsYIxZcHR+nsR08Hr65Uli1HUhMm
	 dTlWO601hDxQJM/ZLdNhAIGTszPRGYnX6ltk5Sii5NdzVRyBVojS2t4vqwEgeb/1ml
	 iqVdfxCznistph296wfP7ckJoLxznLNR0rQD8QUPhq1VGQF2gaOLbxo7DuXQKWGxj8
	 p4uQeHv+UF0HaQjXSkm+DNTIW1wgHZHGR0tSYITc/dqCjq0HpgwPfUWZGgNnxc7NLf
	 sdNEhuZ9Sz6c+tlAdQ1urva6SaqYbrto9EafxME+frcsYZBtVXF7/8slr3sZ0eU+QW
	 MSngWiKHfUmBw==
Message-ID: <3114260e-5e02-4e93-a903-609f318344a9@kernel.org>
Date: Mon, 28 Dec 2026 19:15:51 +0100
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
Subject: Re: [PATCH mptcp-net] mptcp: diag: fix listeners missing from the
 dump
Content-Language: fr
To: Luciano Nery <luciano@lucianonery.dev>
Cc: martineau@kernel.org, geliang@kernel.org, fw@strlen.de,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261227213640.1851610-1-luciano@lucianonery.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261227213640.1851610-1-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Luciano,

On 27/12/2026 22:36, Luciano Nery wrote:
> "ss -Ml" does not show all MPTCP listeners when several of them share a
> bucket of the listening hash, for example with SO_REUSEPORT. With N
> listeners on the same address and port:
> 
>   opened: 1 2 3 8 16
>   shown:  1 2 2 4 6

Thank you for the patch. I had almost the same one locally -- see below
-- but I didn't have time to send it.

> diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
> index 62d8f1fa7a40..8382f0c61f80 100644
> --- a/net/mptcp/mptcp_diag.c
> +++ b/net/mptcp/mptcp_diag.c
> @@ -131,7 +131,6 @@ static void mptcp_diag_dump_listeners(struct sk_buff *skb, struct netlink_callba
>  				return;
>  			}
>  			diag_ctx->l_num = num + 1;

This line can be removed: after a dumped socket, ++num makes num equal
to l_num, so nothing else is skipped in this bucket. l_num is then
always overwritten: with num when the message is full, or with 0 at the
end of the bucket.

Other than that, the patch looks good to me, I can drop the line above
when applying the patch if you are OK with that:

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

I suggest applying it in mptcp-next, as a non-urgent fix, following
netdev rules. I might try to do that tomorrow if there are no other
comments.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

