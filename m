Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262788;
	b=wV5ye+DJhEIKc9ygQdXmmf0ocM+6WYQ2wtkIhfOF9rsw0fll4vXkyoXgtY6qj4xtqsD1
	 PQzWygJhRhmE3meJ3Xm+LPOCZuqJ5WKb2crswpjfozC3c/Lab6FtqtrgC9fYkEX/1XzXP
	 8YViXoh//BZi7UhtGEwKDoYYbVs+CmaevN4d2x9CB23zNrZUuQUvoiou1xHoaJmg5tkXj
	 ppj2Jpq6QY5SMPNChLgUud/8CrLkZuMzPmq+Ct6UehqZRFfmScXkmexO/ZEWcsmiRaH+e
	 eTKvzTGijvx6FMih/qt+lnoieyGk7B8uJAAWetDKiawnNfV61GNnuc+RW04RYHCAXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jH6WcebCo3uPkRxquFxzgL2HxD/JiHYB7y5y6JoEZoc=;
	b=tFK2zbesL1k3S6wxj5j9zR93gIT5/lr38gWjqEZ+vavgEW+JgpOu/KZH+8wS8DkTrEG8
	 sYIV+QycwyoljxI+H12JScYFVT3C9+Sx8cYpvIFwQkWDnRV3Fo12OCFriZpa07B9VHovf
	 fnmHPGF+xp3TxDhG7M+IHl086whJsibJtFSzXt2FU5v/U1cuI5qFFqijB7OCHIEY3Q+w2
	 r+rgboq6xnylBea49ElrAy9+Hz976Z3XsvyDsjbHcJlFHwQ7r1bhuatMs0EEou+Uu0vBt
	 AvDskGfKYj+ObPsBA9s4VpzEtc7sOf/vbRBWKLimfdL6R6fTlHpnumSRUBapB/EqmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgQVasZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B55606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgQVasZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848F91F000D9;
	Sat, 26 Dec 2026 05:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262787;
	bh=jH6WcebCo3uPkRxquFxzgL2HxD/JiHYB7y5y6JoEZoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgQVasZIjHAg/KfAHgfU2+baG1uxAYrLmYlt6CbbiHRy5+P6dPsmkQc20Uv1uj2PY
	 kfHi7JiWcaVPBze0IVc15dlE9zbjq/Vy6FJ3p4V1uBYd/7pQqiDodjefPSKxX3eVip
	 ej2WCbm0x+xdwfscVIpSnXtKI/U2wx0nteqbHZZseZz5ont/PvDsaq1CH4pioYNsHV
	 GX5xsQAP1uLa2KDMznrZyu8mJv0jeGrDUvQzwH5CBXLwU9f5PXB/V4cWfRWvh2KQn2
	 cdICMFUP+i+4VV74Te/pzTNcK46ZmkD7ZgCZrge9hnIy3V+WFg8f9wfI+hDVbVTJTJ
	 5L5aVuBNcXVyg==
Message-ID: <sashiko-outbox-288664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 03/10] net: Capture system counter in
 sk_buff for software timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-3-c90526c21bd4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 05:26:27 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: swtstamp_set() repeats clocksource reads on CSID_GENERIC
  clocksources
- [Medium] net: inet_frag_reasm_finish() leaves stale first-fragment
  swtstamp
- [Medium] can: gw: can_can_gw_rcv() bypasses skb_clear_tstamp(),
  leaving stale swtstamp
- [Medium] net: gro: unconditional swtstamp_set() breaks prequeue and
  amplifies reads
--

commit cc77d4752ab336fa0fb0405ef52767bccd55cb42
Author: Christopher S M Hall <christopher.s.hall@intel.com>

net: Capture system counter in sk_buff for software timestamps

This commit adds struct skb_swtstamp to struct sk_buff to record a 60-bit
clocksource cycle count and 4-bit clocksource ID when swtstamp_needed_key
is enabled.  It hooks swtstamp_set() into the GRO and ingress receive paths
and preserves or resets swtstamp across header copy, clear, reuse, and tap
paths.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..336662922f65e 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -5471,6 +5471,23 @@ static inline ktime_t netdev_get_tstamp(struct net=
_device *dev,
>  	return hwtstamps->hwtstamp;
>  }
> =20
> +DECLARE_STATIC_KEY_FALSE(swtstamp_needed_key);
> +
> +/* Capture the raw clocksource counter for later conversion by bound soc=
kets. */
> +static __always_inline void swtstamp_set(struct sk_buff *skb)
> +{
> +	static_assert(BIT(SWTSTAMP_CSID_BITS) >=3D CSID_MAX);
> +
> +	/* cs_id =3D=3D CSID_GENERIC (0) denotes an uncaptured counter value. */
> +	if (static_branch_unlikely(&swtstamp_needed_key) && !skb->swtstamp.cs_i=
d) {
> +		struct system_counterval_t counterval;
> +
> +		ktime_get_system_counterval(&counterval);
> +		skb->swtstamp.cycles =3D counterval.cycles;
> +		skb->swtstamp.cs_id =3D counterval.cs_id;
> +	}
> +}

[Severity: Medium]
Can swtstamp_set() repeat slow clocksource reads on every RX hook when the
active clocksource has clock->id =3D=3D CSID_GENERIC?

If swtstamp_needed_key is enabled while a socket has a bound clock and the
system later switches to a CSID_GENERIC clocksource (for example, TSC
falling back to HPET), ktime_get_system_counterval() still calls
clock->read(clock) and returns cs_id =3D=3D 0.

Because skb->swtstamp.cs_id stays 0, every downstream RX hook on the same
skb repeats clock->read() (contending on hpet.lock with IRQs disabled on
HPET) for an unusable result, while writing non-zero cycles with cs_id =3D=
=3D 0.

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..91d5918a67ab3 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h

[ ... ]

> @@ -4548,6 +4560,8 @@ static __always_inline void skb_clear_delivery_time=
(struct sk_buff *skb)
> =20
>  static inline void skb_clear_tstamp(struct sk_buff *skb)
>  {
> +	skb->swtstamp =3D (struct skb_swtstamp){};
> +
>  	if (skb->tstamp_type)
>  		return;

[Severity: Medium]
Does can_can_gw_rcv() leave a stale source-interface swtstamp on forwarded
CAN frames when CGW_FLAGS_CAN_SRC_TSTAMP is not set?

can_can_gw_rcv() in net/can/gw.c copies swtstamp into nskb via
__copy_skb_header(), then clears nskb->tstamp =3D 0 directly instead of
calling skb_clear_tstamp(nskb).

Because nskb->swtstamp.cs_id stays non-zero, swtstamp_set() skips capturing
a fresh counter on the destination interface, leaving swtstamp diverged from
nskb->tstamp.

[ ... ]

> diff --git a/net/core/gro.c b/net/core/gro.c
> index c093fe388dfe8..90653891f8121 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -668,6 +668,7 @@ gro_result_t gro_receive_skb(struct gro_node *gro, st=
ruct sk_buff *skb)
>  	__skb_mark_napi_id(skb, gro);
>  	trace_napi_gro_receive_entry(skb);
> =20
> +	swtstamp_set(skb);
>  	skb_gro_reset_offset(skb, 0);
> =20
>  	ret =3D gro_skb_finish(gro, skb, dev_gro_receive(gro, skb));

[ ... ]

> @@ -807,6 +809,7 @@ gro_result_t napi_gro_frags(struct napi_struct *napi)
> =20
>  	trace_napi_gro_frags_entry(skb);
> =20
> +	swtstamp_set(skb);
>  	ret =3D napi_frags_finish(napi, skb, dev_gro_receive(&napi->gro, skb));
>  	trace_napi_gro_frags_exit(ret);

[Severity: Medium]
Does calling swtstamp_set() unconditionally before dev_gro_receive() in
gro_receive_skb() and napi_gro_frags() break netdev_tstamp_prequeue =3D 0 a=
nd
amplify clocksource reads on the NAPI poll CPU?

Because skb->swtstamp.cs_id is already set before GRO and RPS queueing,
net_swtstamp_check(!READ_ONCE(net_hotdata.tstamp_prequeue), skb) in
__netif_receive_skb_core() never runs for GRO packets, defeating RPS
timestamp deferral.

It also calls ktime_get_system_counterval() on every incoming segment before
GRO coalescing and discards the result for merged segments, multiplying
clocksource reads on the NAPI CPU by the GRO coalescing factor whenever any
socket enables swtstamp_needed_key.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index d1fb82f80bc16..5be0a1da78e77 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1576,6 +1576,7 @@ EXPORT_SYMBOL(napi_consume_skb);
>  static void __copy_skb_header(struct sk_buff *new, const struct sk_buff =
*old)
>  {
>  	new->tstamp		=3D old->tstamp;
> +	new->swtstamp		=3D old->swtstamp;
>  	/* We do not copy old->sk */
>  	new->dev		=3D old->dev;
>  	memcpy(new->cb, old->cb, sizeof(old->cb));

[Severity: Medium]
Does copying swtstamp in __copy_skb_header() cause reassembled fragmented
packets to keep the first fragment's swtstamp instead of the completing
fragment's?

In inet_frag_reasm_prepare(), skb_morph(skb, head) calls
__copy_skb_header(skb, head), overwriting the completing fragment's swtstamp
with the offset-0 fragment's value.  inet_frag_reasm_finish() restores
head->tstamp and head->tstamp_type from q->stamp, but not head->swtstamp.

As a result, head->swtstamp diverges from head->tstamp on reassembled
packets, and fragment queues delayed past the ~250 ms snapshot history
window will fail counter conversion and drop the receive timestamp to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D3
