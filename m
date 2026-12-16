Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444722;
	b=Jl0eyVYVSKoU0NMw5JGi5aenx2CovUG5pA+08Jvh1PR1DC4PK48hn/DuF22ZvWUvUO0y
	 +in+r6qTtc/z2Wd1NQy4cxo6Pj4hSwUrx6M0aDkeEQeiBB7UIAV2QQDVuDHQN+19x18M4
	 h34/2+/77yMipDPVmqytrldI2DfFeAj2WTNR+DX0EU0nCbj1SqDRGw+84TJJKcv2PcTSs
	 9ElZ03DEG5cCGDET/Gr+FQoUTayHn9AmLFfDtW+SprV7UYGHoQyaLQMlIKGANR4Jl81j+
	 p1275NQppDlCg5dLp4NBUmW8qv920NMy46GOD81IshM65J6wujIlMD+FYMg5s8SiaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444722;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5/VSz1bcX4hj2RilbisY4yZ01jN6+L2Q1BvUvKkE6Q=;
	b=seTxW1qjvSNPwrS4vlUqR89lfGcODy0bt0MlttU2CNfIHsrkFzh9iFZF5Iy++aTkdBb+
	 WeJiOIHL4pyoqbZ8YJKWkhLqHcFAaPxPi7t7kjuqWTAzzbEp1Nn77spTJVNebIiu/D8ru
	 U7bmSac73fm2TkvhgxuMPal1p2CZzPxNZc+q7fP7zcs2zxLI6q5pGNLZmkHGVDyrOOfY7
	 ekuiYEGgXAdZvQ3CyrWgvTnAUKBNOY7BP0sv+qdE+nNCNHF1OK13I1ZcUo/95ZKNeukHE
	 5w17AzjGTG/1WwCK1HJ3Bd6KrAkh/CxhDI2gJ0IINLNj65UUVQ37j9zzu6zlYYZ7oUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMd3sd2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88083606A6A0
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 18:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMd3sd2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600161F01562
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 18:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444722;
	bh=D5/VSz1bcX4hj2RilbisY4yZ01jN6+L2Q1BvUvKkE6Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QMd3sd2nwgUOiMkp+GWhyBI1NtrRHFwQshtXLNhaQHYHkvu3M/3BTWpl/1XmOsdDU
	 ZbMPVoVJ1X+i8mnVySreZWy5kEGQYzKRmPla8n/eU8q+GU8W5R4FYTeTaiyjTlJS25
	 mowY2ZKC1QdRbKa5M2ZUMJs+6BMbM3wLfwSoQODavQZiSnuAqLN/pJOQ22BQjfqUMM
	 AX5A09FVEA4SqXMUoQcE5O0zoqSAhpeaIB7ctTuc1hlNyaueE9pmplbJHL8QeULGhB
	 ebnRuMR6YiAhXPC1Gd0MV/d8FUgOc9Kwp3Nrg6ddSZelpCTM2wdRXMln0DcEAvojmN
	 c7ET/V4FJUAbA==
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-486f013db83so857241fac.0
        for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 10:12:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpxQ7kjqJXJVCLomG6iFVREfKsHnvyFs7ZFFXW6oqMTYfSeTqpD6LXnbO6Pajp0iDPXs/x9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEr1XSQ+vgIT7ivf9AzkX0ICipbKIAABCOwTcqXKD9c6O3N0ex
	4UbAADCjvfEBblFWZ4nWZ/HfY24gZyv2T0ID9hKzDCVlrr+s44FiuzxkPln75sCxi1aMD9Wy6mG
	0p6y5dXIm5A/nuJN3qE5N2m1Yd5t2RZ4=
X-Received: by 2002:a05:6820:1f13:b0:71c:b9ea:632a with SMTP id
 006d021491bc7-71f6bd185bamr2646755eaf.71.1797444721389; Wed, 16 Dec 2026
 10:12:01 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev> <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214020143.1677305-3-xuanqiang.luo@linux.dev>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 19:11:50 +0100
X-Gmail-Original-Message-ID: <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
X-Gm-Features: Aa3M54pHcshdPOBDUhrcnqNDTjuy7FwB7moN3ZHEUQIGaAXchKh-exRt_LV7YkI
Message-ID: <CAL4Wiiqwnv0wz5kFkaSm9=HQNC8-rkbvuFg5DtdkeFCsf9nASQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 2/6] ipv4: avoid a stack canary in ip_finish_output2()
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	David Laight <david.laight.linux@gmail.com>, Gang Yan <gang.yan@linux.dev>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 03:03, Xuanqiang Luo <xuanqiang.luo@linux.=
dev> a =C3=A9crit :
>
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> ip_neigh_gw4() passes the address of its by-value @daddr argument to
> __neigh_create() when the lockless lookup finds no neighbour.
>
> Once inlined, this forces a stack canary (CONFIG_STACKPROTECTOR_STRONG=3D=
y)
> into its callers, ip_finish_output2() being the one in the transmit path
> of every IPv4 packet, although creating a neighbour is rare compared to
> finding one.
>
> Change ip_neigh_gw4() to take a pointer to the address, like
> ip_neigh_gw6(). All callers have the address in the route, in the packet,
> in static storage or in another object that is not on their stack.
>
> Call it only once in ip_neigh_for_gw() and ipv4_dst_neigh_lookup(), so
> that the lookup and the creation are no longer inlined twice there.
>
> Change the type of ipv4_nh in struct bpf_nh_params to __be32, since its
> address is now given to ip_neigh_gw4().
>
> Note that skb_do_redirect() and nf_flow_offload_ip_hook() still need a
> canary for other reasons.
>
> $ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
> add/remove: 0/0 grow/shrink: 1/5 up/down: 3/-769 (-766)
> Function                                     old     new   delta
> nf_flow_offload_ip_hook                     2065    2068      +3
> ip_do_fragment                              1441    1425     -16
> skb_do_redirect                             4529    4446     -83
> ipv4_dst_neigh_lookup                        684     587     -97
> vrf_finish_output                           1614    1345    -269
> ip_finish_output2                           1775    1471    -304
> Total: Before=3D24077656, After=3D24076890, chg -0.00%
>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> ---
>  include/linux/filter.h           |  2 +-
>  include/net/route.h              | 16 ++++++++--------
>  net/core/filter.c                |  6 ++++--
>  net/ipv4/route.c                 | 15 +++++++--------
>  net/netfilter/nf_flow_table_ip.c |  4 +++-
>  5 files changed, 23 insertions(+), 20 deletions(-)
>
> diff --git a/include/linux/filter.h b/include/linux/filter.h
> index 84d770aea722..71002d80b91d 100644
> --- a/include/linux/filter.h
> +++ b/include/linux/filter.h
> @@ -871,7 +871,7 @@ struct bpf_skb_data_end {
>  struct bpf_nh_params {
>         u32 nh_family;
>         union {
> -               u32 ipv4_nh;
> +               __be32 ipv4_nh;
>                 struct in6_addr ipv6_nh;
>         };
>  };
> diff --git a/include/net/route.h b/include/net/route.h
> index 3fccd31eb74d..1571e1c6082c 100644
> --- a/include/net/route.h
> +++ b/include/net/route.h
> @@ -406,15 +406,15 @@ static inline int ip4_dst_hoplimit(const struct dst=
_entry *dst)
>  }
>
>  static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
> -                                            __be32 daddr)
> +                                            const __be32 *daddr)
>  {
>         struct neighbour *neigh;
>
> -       neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
> +       neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)*daddr);
>         if (unlikely(!neigh)) {
>                 struct neigh_table *tbl =3D arp_table(dev_net(dev));
>
> -               neigh =3D __neigh_create(tbl, &daddr, dev, false);
> +               neigh =3D __neigh_create(tbl, daddr, dev, false);
>         }

I think Sashiko is right on this one [1].

rt->rt_gw4 can be changed while we only hold rcu_read_lock():
when an ICMP redirect is received, update_or_create_fnhe() calls
fill_route_from_fnhe() on the cached fnhe_rth_input / fnhe_rth_output
routes, and rt->rt_gw4 is overwritten in place, under fnhe_lock.

Before this patch, rt->rt_gw4 was read once, and both the lookup and
___neigh_create() were using this private copy.

After it, ___neigh_create() reads rt->rt_gw4 again, in
trace_neigh_create() and more importantly in

memcpy(n->primary_key, pkey, key_len);

key_len is not a constant, so nothing guarantees a single 4-byte load
here. In theory we could insert in arp_tbl a neighbour for an address
that is neither the old gateway nor the new one.

The window is tiny, but there is no good reason to add this, and a much
smaller patch avoids both the canary and the issue.

Please keep the current ip_neigh_gw4(dev, __be32 daddr) prototype, and
only move the slow path out of line, something like (untested):

/* net/ipv4/arp.c */
struct neighbour *ip_neigh_gw4_create(struct net_device *dev, __be32 daddr)
{
return __neigh_create(arp_table(dev_net(dev)), &daddr, dev, false);
}
EXPORT_SYMBOL(ip_neigh_gw4_create);

/* include/net/route.h */
static inline struct neighbour *ip_neigh_gw4(struct net_device *dev,
    __be32 daddr)
{
struct neighbour *neigh;

neigh =3D __ipv4_neigh_lookup_noref(dev, (__force u32)daddr);
if (unlikely(!neigh))
neigh =3D ip_neigh_gw4_create(dev, daddr);

return neigh;
}

(The export is needed, ip_neigh_gw4() and ip_neigh_for_gw() are used
from modules.)

The address of @daddr is only taken in the out of line helper, so
ip_finish_output2() and friends no longer need a canary, and the
creation path is no longer duplicated in each caller.

Then there is no need for:

- the static const __be32 in bpf_out_neigh_v4()
- the bpf_nh_params.ipv4_nh type change
- open-coding rt_nexthop() in nf_flow_queue_xmit4()
- the changes in ipv4_dst_neigh_lookup()

Calling ip_neigh_gw4() once in ip_neigh_for_gw() is still fine if this
helps the generated code, but this could be a separate patch.

[1] https://lore.kernel.org/netdev/179744053738.3136.4752608148687368101@ke=
rnel.org/

pw-bot: cr
