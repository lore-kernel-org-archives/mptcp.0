Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497037;
	b=1iqRMleKFom4NEtbTbx8l6mGIpumkuG8qtQFgvtORVWbiXIOOoLxXKUZvB9YHGLZFWW9
	 QhZljRzfFGWlG/k1VyOs1vs/Y3TW3XwLZXiRjE4NYPxTkYaux/HzTtpGYKIn0PjBtFKsT
	 0pHD5iyHWvb4wBmqK4CxhdN+jrUnZ+L4BJ8jWv5CNXXgdxwNJbjP6IcU76Owlk9652zRR
	 QdhQitcDYFKXjayncBBBEmE0bj1lF7Z/cMzMroiod46p/hGP10NkMt/mhBFF/eLEmmMNQ
	 qng9yb/zE4v7gNDch/qacOIMbRig2dVB2PGLLkXRriTLEm6mMwpGI+u6C4KXqfbnlNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
	b=SChmwg5nkWzJ4E8h4AEVw56VwCh/dP3orGKPET04MvzH6Nu9kVKCo82iKrXqOEXoDDUF
	 8nuGxlSM6dEPB2OAgd1iC9B7soblIKfTmyee6+blUtvxED2PxIV3Rn4WPiL/fZw7WWvm7
	 0V7DUiVPAAhW98niUpOeeqICZAcbRAByWuiMZ/PUWhXTVg+khnl6CGBtM8by95GGXoWPT
	 KDs0B4PWFfl/PMWr6tk+lanpziJYxY3KfdiPEi+iKjLFtr+xnazorD2o876wK92FMf/RC
	 RtV+SKVf2JBeTCMwUURDzpSXsUhvIbLjkCG5gnPy6Vud1/w03qYslDYCm5jWw4E0Svg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgnJE0Qg;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441CD606A685
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 22:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441CD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgnJE0Qg
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5621f3d78a3so38307501cf.1
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 14:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798497036; x=1799101836; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=MgnJE0QgFX8CpPYXFyMF1wsgnknOMZE5E6QDhDThRj94gdfwXVbjwNRkzSSxgY+yZK
         zY6Nde14C/94HNwSiLpGGXE16xVKwtYe2PpJgXOS04jGvWDzbcY2baTq98hPkF2hBLzY
         IkkAgmNFrTJ/I2na92u2at6JXHyIwjGUYwIzCyRp6TBVpZ4MdLjGemD6qhWe+f+C1fKV
         CffjJBxfms/VmPalvE+Ldn+m1+d4IyvC8bUW3AGhx6/6x4YwJaoy+EuJX3M9rNWqpHLR
         wcKwjEtqdBGXJ4VJvgCPZVA/yUlhDVbb8A8uPHEAl05r6FfQDvDGneOPhdqzl0yhM15R
         GYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497036; x=1799101836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iilr0tIcZiMJ2Bc0FM2J3OvaQeegh1esGH5KJam/5tE=;
        b=omLgGkaeIO5wqYDL2oNdBNqkPeKHU8jcirgZwhPgGVAfTn2qUtWbk4wJc+adNCx1vn
         Fg0iFSnvK85uxyTTlfiQqPkkRN+5nByVwS685tdJHdr2ra4YWOdHIZl6w+XvoCjYkMQr
         epKZ/eTUe0uJ3euuhNDsmyuwsfc7ASd9ui0JJA8X2wWURtTtD2whMV5WCvE8+1FOn8Cl
         EY5AwfVAH7pn5tBP9BQxvFS+rx5riwYmXAQa3+E2C8FZxYGVkWtfI0Ji6nU/dkRWq53b
         Emhqnlq3zCDWhMH/w/BWn5XvaVvfKfYPuZEId2spBROHOLmU0ud6sP4PnJmP+icSawAK
         Zecw==
X-Forwarded-Encrypted: i=1; AL+hErHMU6tvOcyjElIE/eoKXhkX7Vp3+GwN3Jj4f6TKoDDcMoXiAkZHjdsnAK72oiqCnR8zUC3pjw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvGLCOoLqiIKXQmOOkzl3kg/8OZCNXP/ebgBwoH6iZvos6de8H
	Bph7Oeplj2TFULEW+Cr5bx3BFiztKd+8GNPjgecXsvxSK+ZoRy7eBfxdweZQoiCpxifl2bsOHPf
	JjwGdLQ6F2Q==
X-Received: from qtblm13.prod.google.com ([2002:ac8:628d:0:b0:562:3602:ad87])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4d:0:b0:533:3bd5:b6e0
 with SMTP id d75a77b69052e-5608f49dcb3mr346613361cf.59.1798497035526; Mon, 28
 Dec 2026 14:30:35 -0800 (PST)
Date: Mon, 28 Dec 2026 17:30:34 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
Message-ID: <willemb.2f07064fb73c7@google.com>
Subject: Re: [PATCH RFC net-next 03/10] net: Capture system counter in sk_buff
 for software timestamps
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> Currently, software receive timestamps are currently taken early in
> the ingress path using CLOCK_REALTIME before the destination socket is
> known. To support binding clocks other than CLOCK_REALTIME, for
> example, an auxiliary clock (CLOCK_AUX), capturing CLOCK_REALTIME is
> useless; Auxiliary clocks use an independent time base that is not
> related to CLOCK_REALTIME.
> 
> Add struct skb_swtstamp to struct sk_buff to record a 60-bit clocksource
> cycle count and 4-bit clocksource ID (cs_id == CSID_GENERIC denotes an
> uncaptured value) when the swtstamp_needed_key static branch is enabled.
> Place swtstamp immediately after the headers group before alloc_cpu and
> tail so skbuff_clear() zeroes it on allocation, and preserve or reset it
> across __copy_skb_header(), skb_clear_tstamp(), napi_reuse_skb(), and
> dev_queue_xmit_nit().
> 
> The 60/4 bit split accommodates future growth in clocksource ID values
> defined include/linux/clocksource_ids.h and sufficient counter value
> range to accommodate wrap around. A 60 bit clocksource counter value
> wraps in years.
> 
> Hook swtstamp_set() in gro_receive_skb(), napi_gro_frags(), and the four
> ingress paths alongside net_timestamp_check().
> 
> On x86_64, swtstamp packs into the end of cacheline 2 (offset 184) with
> no new alignment holes; struct sk_buff grows from 232 to 240 bytes (4
> cachelines), struct skb_shared_info remains 320 bytes, and struct
> sk_buff_fclones grows from 472 to 488 bytes (remaining 8 cachelines).
> 
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  include/linux/netdevice.h | 17 +++++++++++++++++
>  include/linux/skbuff.h    | 14 ++++++++++++++
>  net/core/dev.c            | 17 +++++++++++++++++
>  net/core/gro.c            |  3 +++
>  net/core/skbuff.c         |  1 +
>  5 files changed, 52 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc0..336662922f65 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5471,6 +5471,23 @@ static inline ktime_t netdev_get_tstamp(struct net_device *dev,
>  	return hwtstamps->hwtstamp;
>  }
>  
> +DECLARE_STATIC_KEY_FALSE(swtstamp_needed_key);
> +
> +/* Capture the raw clocksource counter for later conversion by bound sockets. */
> +static __always_inline void swtstamp_set(struct sk_buff *skb)
> +{
> +	static_assert(BIT(SWTSTAMP_CSID_BITS) >= CSID_MAX);
> +
> +	/* cs_id == CSID_GENERIC (0) denotes an uncaptured counter value. */
> +	if (static_branch_unlikely(&swtstamp_needed_key) && !skb->swtstamp.cs_id) {
> +		struct system_counterval_t counterval;
> +
> +		ktime_get_system_counterval(&counterval);
> +		skb->swtstamp.cycles = counterval.cycles;
> +		skb->swtstamp.cs_id = counterval.cs_id;
> +	}
> +}
> +
>  #ifndef CONFIG_PREEMPT_RT
>  static inline void netdev_xmit_set_more(bool more)
>  {
> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14..91d5918a67ab 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -601,6 +601,15 @@ struct xsk_tx_metadata_compl {
>  	__u64 *tx_timestamp;
>  };
>  
> +/* Added together must be <= 64 */
> +#define SWTSTAMP_CYCLES_BITS 60
> +#define SWTSTAMP_CSID_BITS 4
> +
> +struct skb_swtstamp {
> +	u64 cycles	: SWTSTAMP_CYCLES_BITS;
> +	u64 cs_id	: SWTSTAMP_CSID_BITS;
> +};
> +
>  /* This data is invariant across clones and lives at
>   * the end of the header data, ie. at skb->end.
>   */
> @@ -888,6 +897,7 @@ enum skb_tstamp_type {
>   *	@network_header: Network layer header
>   *	@mac_header: Link layer header
>   *	@kcov_handle: KCOV remote handle for remote coverage collection
> + *	@swtstamp: clocksource counter and ID captured at RX, zero if not captured
>   *	@tail: Tail pointer
>   *	@end: End pointer
>   *	@head: Head of buffer
> @@ -1100,6 +1110,8 @@ struct sk_buff {
>  
>  	); /* end headers group */
>  
> +	/* Zeroed by skbuff_clear(), so it must stay before @tail. */
> +	struct skb_swtstamp	swtstamp;
>  	u16			alloc_cpu;
>  

We cannot expand sk_buff itself.

There are other ways of sending data along, such as skb extensions.
Not saying that that is the preferred option, just an example.

Or, use skb->tstamp and the remaining bit in skb->tstamp_type to
denote this cycle mode.

Similar to how commit 97dc7cd92ac6 ("ptp: Support late timestamp
determination") added a union  in struct skb_shared_hwtstamps.
