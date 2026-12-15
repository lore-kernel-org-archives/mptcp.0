Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300314;
	b=qoOGDd2o++o+HMs2L3aEjfhvyichto87igvvXvvjkKOURT4ppa+iW0wQsTwApt7CZ8pW
	 Yam3CU036TjQIb0doE02HykSdsSvZyCh27in7SaT6mi2Fa832R/Cg2E2KM3WbpdujYBDs
	 epGg/DabDcDtNths1zHhwV3ToZFJYvMOxBDHg3Kpi2gYLVeqbPZ+tY2lQyqhbKgyKW9uY
	 7+ztSMfMXHqwvwNWXGtfKcpmKkkE6FuSli7ca4K7m+f6gClZCUJvnggfdaZttnxDsaL2A
	 o3pRjLcs4CAyS/K+zzqGcOP08M9aT8KdTRXkqMnvbrXd5lhAPtl/sm8kz98SP/JzLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SkaqhdCHv+PlF6AjCzpPcZaf7HzK0jBUB+lBT0I2k0E=;
	b=CkiCb6rr4bCXdgd02TtIzxhK4HhG7cToGf53nNNqU1ukmEacEFNr3r6+w/eleH2qhF8y
	 avbPPOq30PRfkRwsDzd/ZHl6ULwNgrcRWUXkkVXAwfmPY+is4WtczCulghoqLh210QskX
	 hO4k4nqmLQx24mlsb4GCiz1nr40sscpJAwJAMMNMiOibKcF6U6i6Y+F6GYrBPRjp590mK
	 zBM49/5ouYJPvEORFNbvKJbLYoCw+2UaLAabPWKlVZDpBCWOGKDl6Im76rcI/nMaDQWD6
	 9ZyBL2Q78DONV6ZoWI8hfi7Sz6Q2idzP/zzaLKxj8RFAOGmuLvIyVDR5OVNdJ+a1++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laIOVPwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF6606A31D;
	Tue, 15 Dec 2026 02:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laIOVPwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33391F00936;
	Tue, 15 Dec 2026 02:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300313;
	bh=SkaqhdCHv+PlF6AjCzpPcZaf7HzK0jBUB+lBT0I2k0E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=laIOVPwK1hV2TKXu7Wz3F3NAejLqV5XKpmjDWyYd+1i0rGfy4zAocTa64Wv6EysAO
	 ueC9joAblhgcsexplodawWFAptz5SNKW/J6nkeUE2LWz3dR/M8oM7gvO2CRtNh6LvJ
	 p5xBmPj51EpCRuyzCYJqK51bYg1CuKrSMtyIyG41H6a33vDxils2YAUoVeYPvtmh4k
	 /nyUztOvZgUpff6SA3GnyidteA2apwSN42Q+9UQM99kHo3oKynpL4bVccQluaTuJ4m
	 eDcXg2s4Rx9YvUq6uIqEk1i7Q1TXZhrQXTCvZKHj4TaE7ix3rIQpMXaY5QPGEZPb99
	 XrsEIelQ7dNWA==
Message-ID: <sashiko-outbox-269810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/6] ipv4: avoid a stack canary in
 ip_finish_output2()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuanqiang Luo" <xuanqiang.luo@linux.dev>
Cc: bpf@vger.kernel.org, mptcp@lists.linux.dev
In-Reply-To: <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
 <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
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
Date: Tue, 15 Dec 2026 02:05:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ipv4: ip_neigh_gw4() passes mutable &rt->rt_gw4 to
  __neigh_create()
--

commit d73e182c4d06e38086e6192ce8761bafe6d89649
Author: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

ipv4: avoid a stack canary in ip_finish_output2()

This commit changes ip_neigh_gw4() to accept a pointer to the IPv4 address
rather than passing it by value, avoiding a stack canary in callers such as
ip_finish_output2() when __neigh_create() is inlined.  Callers are updated =
to
pass pointers to existing address storage and to call ip_neigh_gw4() once.

> diff --git a/include/net/route.h b/include/net/route.h
> index 3fccd31eb74df..1571e1c6082cc 100644
> --- a/include/net/route.h
> +++ b/include/net/route.h
> @@ -406,15 +406,15 @@ static inline int ip4_dst_hoplimit(const struct dst=
_entry *dst)
>  }
> =20
>  static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
> -					     __be32 daddr)
> +					     const __be32 *daddr)
>  {
>  	struct neighbour *neigh;
> =20
> -	neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
> +	neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)*daddr);
>  	if (unlikely(!neigh)) {
>  		struct neigh_table *tbl =3D arp_table(dev_net(dev));
> =20
> -		neigh =3D __neigh_create(tbl, &daddr, dev, false);
> +		neigh =3D __neigh_create(tbl, daddr, dev, false);
>  	}
> =20
>  	return neigh;
> @@ -425,17 +425,17 @@ static inline struct neighbour *ip_neigh_for_gw(str=
uct rtable *rt,
>  						bool *is_v6gw)
>  {
>  	struct net_device *dev =3D rt->dst.dev;
> -	struct neighbour *neigh;
> +	const __be32 *daddr;
> =20
>  	if (likely(rt->rt_gw_family =3D=3D AF_INET)) {
> -		neigh =3D ip_neigh_gw4(dev, rt->rt_gw4);
> +		daddr =3D &rt->rt_gw4;
>  	} else if (rt->rt_gw_family =3D=3D AF_INET6) {
> -		neigh =3D ip_neigh_gw6(dev, &rt->rt_gw6);
>  		*is_v6gw =3D true;
> +		return ip_neigh_gw6(dev, &rt->rt_gw6);
>  	} else {
> -		neigh =3D ip_neigh_gw4(dev, ip_hdr(skb)->daddr);
> +		daddr =3D &ip_hdr(skb)->daddr;
>  	}
> -	return neigh;
> +	return ip_neigh_gw4(dev, daddr);
>  }

[Severity: Medium]
Can passing &rt->rt_gw4 directly to __neigh_create() race with in-place
updates to rt->rt_gw4 on live cached routes?

Previously, ip_neigh_gw4() took daddr by value, so rt->rt_gw4 was copied on=
to
the stack before __neigh_create() took its address.  Now ip_neigh_for_gw()
(as well as ipv4_dst_neigh_lookup() and nf_flow_queue_xmit4()) passes
&rt->rt_gw4 directly to __neigh_create().

Unlike IPv6 routes, IPv4 cached routes (fnhe->fnhe_rth_input and
fnhe->fnhe_rth_output) have rt->rt_gw4 updated in place under fnhe_lock when
an ICMP Redirect arrives, while transmit and lookup callers only hold
rcu_read_lock():

CPU0                                CPU1
ip_finish_output2()
  ip_neigh_for_gw(rt, skb, ...)
    ip_neigh_gw4(dev, &rt->rt_gw4)
      __ipv4_neigh_lookup_noref(...)
      __neigh_create(tbl, &rt->rt_gw4, ...)
        ___neigh_create(...)
                                    __ip_do_redirect()
                                      update_or_create_fnhe()
                                        fill_route_from_fnhe()
                                          rt->rt_gw4 =3D fnhe->fnhe_gw
          memcpy(n->primary_key, pkey, key_len)  <-- data race / torn read

Because key_len is a runtime value, ___neigh_create() copies it with an
out-of-line memcpy() (such as byte-oriented rep movsb on x86_64 with FSRM),
which provides no 32-bit single-copy atomicity.

A concurrent write to rt->rt_gw4 can tear the 4-byte address, bypassing the
memcmp() deduplication in ___neigh_create() and inserting a bogus neighbour
entry into arp_tbl, in addition to causing a KCSAN data race.

Moving the slow-path __neigh_create() call into a noinline helper that takes
__be32 daddr by value would keep the stack canary out of ip_finish_output2()
without exposing a live &rt->rt_gw4 pointer to ___neigh_create().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214020143.1677=
305-1-xuanqiang.luo@linux.dev?part=3D2
