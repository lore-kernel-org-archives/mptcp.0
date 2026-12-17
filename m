Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501784;
	b=0Y+gFyuX/7qXjF8q3Nc2g8VmAAAr3eZZeYvkKs6wxdj6Phut7bG2nFtahQHDNcoWjf/s
	 ZJCVdZ9ljL4fOowI+R8Pdk1yeBLDxKt8uDJT99VSGmTXNPlfPNVy9vr1HewaVgxLB3TXd
	 WDlnnVNJKLITGL2mh3aKbTD4yt6D3WA8heRJEiYMcN3xq+PmYEoKtCeMzl3EeFu3/ZtWu
	 Ex+MqKvLiN68A2btRxJbzIy25153RvsMTStSK5QZVP5Akg/+wZHl/8aIfDFAUtlc07Xvd
	 8cU78UCcxJs/Q8FqSkXOHYwc7cGPv69tr8ZYpr+dO840C1NXHoGQxx2cnGw3XzlY24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501784;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Fu2flo9aJNGVj3e+zuaFb79V/qxzrHmX0Aw/PSxKK5A=;
	b=nTXFxGeowOlJAbNkw73V+7NKsqjsh3gUTl4dKFmuKzMI8fPWo+7IcNET/J9SgMS7QEgc
	 rsEZJIxqkhISSMlip9337W12u1tgqYeOgz25eRLoraho5L7q5on41014OMjNerbaIW9r9
	 RrgzfgyzPPfbCdcvO91GK/783Oqx+zcxL+PmL2GnaVad80b637+5k4Xcc43XVhIcg2Dyf
	 f7OIXiIQt6wScHQjxMfteWWmSUQBOHgst8tDGhwCe13p/fIIh4V0TPIGDtgyOmIhrYZ1q
	 8d0VAX/hZGGZ7SygIeGFlBJCXuXBo0ALvwwOWTwCfVgvSw1YBQq9V4WEwTWZZEBogmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOdTNkDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA55606A31D;
	Thu, 17 Dec 2026 10:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOdTNkDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6BF1F0156D;
	Thu, 17 Dec 2026 10:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501784;
	bh=Fu2flo9aJNGVj3e+zuaFb79V/qxzrHmX0Aw/PSxKK5A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VOdTNkDrOADaB1pxoksUT8UKNIJDu+rOC3ITcPaVYBpImKTxxZC3Cz4eQHD0GnTJW
	 mfyAcMoltpD09sFuNe2pg1dKV1Jnj55F3oO6b+e+Rf2MdOdROSOTscFBA4CuCOIpuH
	 jPVx/fBQnzRL34ZWkUEOJfpPKtP3q8iMjeUgvmq8lIr0QG4d7Cfq2ZSn3v/HmeCH9n
	 yb2GxyMHGAqHSA9NgOmcth65/gP5EtHBcdNDJD+QPDAXizNTRIFyQIxIwABuKFQXgO
	 mLgY0ZGpwogJTmx46G91XKfhwYaKOinIEgEo0MIYev687JRarXio7mAvc1zjaVg5lU
	 GTPL4Vdb8n2gQ==
Message-ID: <3f01621e-4b8e-4b2b-8e29-19d5ac0eff54@kernel.org>
Date: Thu, 17 Dec 2026 11:02:50 +0100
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
Subject: Re: [PATCH net 0/9] mptcp: misc fixes for v7.5-rc0
Content-Language: fr
To: netdev@vger.kernel.org
Cc: Geliang Tang <geliang@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>,
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>,
 mptcp@lists.linux.dev, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>, Kyuwon Cho <kyuwoncho18@gmail.com>,
 Mat Martineau <martineau@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 15/12/2026 17:47, Matthieu Baerts (NGI0) wrote:
> Here are some unrelated fixes:
> 
> - Patch 1: avoid reading past truncated MPTCP options. A fix for v5.6.
> 
> - Patch 2: process a DATA_FIN received with old data: it might never be
>   acked, and the reader never get the EOF. A fix for v5.9.
> 
> - Patch 3: force the charge for the first skb of an idle subflow, not to
>   leave data unsent above the memory limit. A fix for v5.11.
> 
> - Patch 4: set SEND_SHUTDOWN when a subflow error closes the connection:
>   a sender could stay blocked forever. A fix for v5.12.
> 
> - Patch 5: keep room for the infinite mapping after a fallback, not to
>   stall the connection after an MP_FAIL. A fix for v5.19.
> 
> - Patch 6: let TCP send the data of an orphan after a fallback, instead
>   of resetting it after the close timeout. A fix for v6.1.
> 
> - Patch 7: fix SIOCINQ reporting INT_MAX while the data from a TFO SYN
>   is queued, also affecting the rcvbuf autotuning. A fix for v6.2.
> 
> - Patch 8: count port-based endpoint listeners as in use, and avoid a
>   warning. A fix for a fix introduced in v6.4 and backported to v6.1.
> 
> - Patch 9: continue the last mapping after a fallback, not to stall
>   after a probe or a reinjection. A fix for v6.19, backported to v6.6.

TL;DR regarding the AI reviews: pointing at pre-existing issues (plus
asking me to add dependences that are already in stable...), some of
them are already fixed.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

