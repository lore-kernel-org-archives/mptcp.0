Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262790;
	b=PO+Sd+ItxpNJuxx4VQNlwK6Vql+Os194w3JO+tPjZseXrJpmm99lSM1V2xqa4sWLTvj2
	 kNxmmpsm9+Xj+zYmqKOqAOPIEFZMXM2Lu7aOxhI3fPnSBy9U2IO5fSo/7dc+U3wItITo1
	 BduYEy4Ln02fhSW5DGz9Llvn8hBMQChjMSN4pOwW/Ja+dqviMShoypTOCF+PyF+LH+l9L
	 IGe/IHIYR0BT1uVQDUYOeadCnh6eFStHILHx/g8BOf0fddVU/ZgJDoBrkftpU2bNQHfT1
	 n7fmRrrhyTUL5kodcRQbmv0hNgdF/R4OYQkSD+LuZPVmn/932DPK8yhgszmidK6cqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ysLOEmvwh/pe+vl5yJwWzxQxSVnFU7vXGIZyq7h6qDA=;
	b=1JGzITSyjW8I2O9q7CgNmwK5SaVp1jOCqrcC7ztaIRXd6SwSDClwcHLsOoUTC7xqPEj9
	 nOMttckrca3DUgF/zx3uAwII7XMamaCY71gPO15j34UWOfnQIalCTDmCQRBNK1PBiJ0YS
	 vhyRTo43ivzdYKZt9WGQ7IkAuBBN4EKKM64qMs+5cAbB6sYTODaU/ePeeN737q/NM8bRc
	 6HInOYQjf6RjGTIjfEWQ61bosgDcEHjbmn9QlSgiVZWMQJERIdL2eEBDP1gvcCBtn1FTq
	 BKz6HEYMbjmI399o7SYR6dpZLJi29XphsQOM3/nbDLFCHPuAcxXuth5TXk6wpbfT5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8DFXjYJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DF3606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8DFXjYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF541F000D9;
	Sat, 26 Dec 2026 05:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262790;
	bh=ysLOEmvwh/pe+vl5yJwWzxQxSVnFU7vXGIZyq7h6qDA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8DFXjYJLSKiZlmZI98Ok4jLUvTjz90VyAWKfEiFuSboI2IWXq58TUmN1Y5Ba8pW2
	 V/RjEnAIjKVKy6yR+bDHP8bB8TD8Vy+INKAg0jvlBlm3hQSKdz0oapb99x9QFl541g
	 +fvFsyUAn09rBKZJfs4mM47nCjMPOOnea/l+zgVohzlPOEnwoQ3FTLzQ9cKL9S9Epl
	 ZanIOV4/Ds89+5mytVKYmVB5XXKx8Jf3p5ExsUKBezWSOpHUMhfSv9OmJ9/dfaCy6a
	 dStJOEsoBCJyRFC2BVUZXWt6PBUeziC229+JzhXVfVtZM4i1XQ3Mljuyf1Qz8WG3HY
	 su/H9Sc4dk/CQ==
Message-ID: <sashiko-outbox-288669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 08/10] packet: Support
 SOF_TIMESTAMPING_BIND_CLOCKID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-8-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-8-c90526c21bd4@intel.com>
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
Date: Sat, 26 Dec 2026 05:26:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: TX_RING bound timestamps in __skb_tstamp_tx() break on
  TSONLY/TX_SCHED
- [Medium] net: data race in skb_clone_stamped() mutating shared
  zerocopy orig_skb
- [Medium] packet: TX_RING completion can leak CLOCK_REALTIME on
  bound-clock sockets
- [Medium] packet: IP fragment reassembly leaves stale fragment 0
  swtstamp on skb
- [Medium] net: missing ordering between sk_swtstamp_clockid and
  tsflags/SOCK_SWTSTAMP_RX
- [Medium] packet: unconditional sk_tsflags load before drops in
  tpacket_rcv()
- [Low] packet: extra skb_clone() and double swtstamp_skb_time() on
  copy_thresh path
--

commit 26130f4ae1f2b99a3522053ae65f4b2d91da6ad3
Author: Christopher S M Hall <christopher.s.hall@intel.com>

packet: Support SOF_TIMESTAMPING_BIND_CLOCKID

This commit enables SOF_TIMESTAMPING_BIND_CLOCKID on AF_PACKET sockets
across recvmsg(), PACKET_MMAP RX_RING (TPACKET_V1..V3), and TX_RING.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index ea623d70cfd31..f4cb3ffec3d8e 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6160,6 +6160,25 @@ static void skb_tstamp_tx_report_bpf_timestamping(=
struct sk_buff *skb,
>  	bpf_skops_tx_timestamping(sk, skb, op);
>  }
> =20
> +/*
> + * Orphaning a zerocopy PF_PACKET frame completes the TX_RING entry, whi=
ch
> + * reads its software timestamp from @orig_skb.
> + */
> +static struct sk_buff *skb_clone_stamped(struct sk_buff *orig_skb, ktime=
_t kt)
> +{
> +	ktime_t tstamp =3D orig_skb->tstamp;
> +	u8 type =3D orig_skb->tstamp_type;
> +	struct sk_buff *skb;
> +
> +	orig_skb->tstamp =3D kt;
> +	orig_skb->tstamp_type =3D SKB_CLOCK_REALTIME;
> +	skb =3D skb_clone(orig_skb, GFP_ATOMIC);
> +	orig_skb->tstamp =3D tstamp;
> +	orig_skb->tstamp_type =3D type;
> +
> +	return skb;
> +}
> +

[Severity: Medium]
Can skb_clone_stamped() race on a shared zerocopy orig_skb?

skb_clone_stamped() overwrites orig_skb->tstamp and the headers bitfield
byte containing orig_skb->tstamp_type in place without checking
!skb_shared(orig_skb) or restricting to UBUF_TYPE_TPACKET.  With
SOF_TIMESTAMPING_OPT_TX_SWHW alongside hardware and software TX
timestamping, drivers such as e1000_xmit_frame() take a reference with
skb_get() and schedule a PTP worker before calling skb_tx_timestamp():

CPU0                                CPU1
e1000_xmit_frame()
  skb_get(orig_skb)
  schedule_work(&tx_hwtstamp_work)
  skb_tx_timestamp(orig_skb)
    __skb_tstamp_tx()
      skb_clone_stamped(orig_skb)
        orig_skb->tstamp =3D kt
        orig_skb->tstamp_type =3D ...
                                    e1000e_tx_hwtstamp_work()
                                      skb_tstamp_tx(orig_skb, ...)
                                        skb_clone(orig_skb)
                                          __copy_skb_header()
                                            old->tstamp / old->headers
                                              <-- data race

This creates a data race on orig_skb->tstamp (risking torn 64-bit reads
on 32-bit platforms or leaking the bound timestamp into the hardware
timestamp clone) and a non-atomic read-modify-write on the bitfield byte
shared with tstamp_type.  It also runs on MSG_ZEROCOPY skbs with
SKBFL_DONT_ORPHAN where skb_orphan_frags() is a no-op.

> @@ -6205,7 +6224,10 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  #endif
>  			skb =3D alloc_skb(0, GFP_ATOMIC);
>  	} else {
> -		skb =3D skb_clone(orig_skb, GFP_ATOMIC);
> +		if (bound && tstype =3D=3D SCM_TSTAMP_SND && skb_zcopy(orig_skb))
> +			skb =3D skb_clone_stamped(orig_skb, bound_kt);
> +		else
> +			skb =3D skb_clone(orig_skb, GFP_ATOMIC);
> =20
>  		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);

[Severity: Medium]
Do TX_RING bound timestamps break when SOF_TIMESTAMPING_OPT_TSONLY or
SOF_TIMESTAMPING_TX_SCHED is enabled?

With SOF_TIMESTAMPING_OPT_TSONLY set, __skb_tstamp_tx() takes the tsonly
branch and never stamps orig_skb, so TX completion runs
tpacket_ubuf_complete() with orig_skb->tstamp =3D=3D 0 and leaves the TX_RI=
NG
entry without a software timestamp.

With SOF_TIMESTAMPING_TX_SCHED set, __dev_queue_xmit() invokes
__skb_tstamp_tx() with SCM_TSTAMP_SCHED before the driver runs
skb_tx_timestamp().  Because tpacket_snd() does not set SKBFL_DONT_ORPHAN,
the plain skb_clone() call runs skb_orphan_frags(orig_skb) ->
tpacket_ubuf_complete() with a zero timestamp and clears
SKBFL_ALL_ZEROCOPY, so skb_zcopy(orig_skb) is already NULL by the time
SCM_TSTAMP_SND runs.

Also, the commit message states that tpacket_ubuf_complete() runs from
skb_orphan_frags_rx() inside __skb_tstamp_tx(), whereas it actually runs
from skb_orphan_frags() inside skb_clone().

[ ... ]

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index a62fb078b0523..5b0dfb5801aad 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c

[ ... ]

> @@ -473,6 +473,32 @@ static __u32 tpacket_get_timestamp(struct sk_buff *s=
kb, struct timespec64 *ts,
>  	return 0;
>  }
> =20
> +/* A socket bound to a clock only gets software timestamps from that clo=
ck. */
> +static __u32 tpacket_get_bound_timestamp(struct sk_buff *skb, struct soc=
k *sk,
> +					 struct timespec64 *ts,
> +					 unsigned int flags)
> +{
[ ... ]
> +}
> +
>  static __u32 __packet_set_timestamp(struct packet_sock *po, void *frame,
>  				    struct sk_buff *skb)
>  {

[Severity: Medium]
Can tpacket_ubuf_complete() -> __packet_set_timestamp() leak a
CLOCK_REALTIME timestamp into a TX_RING frame on a clock-bound socket?

__packet_set_timestamp() calls tpacket_get_timestamp(skb, &ts,
READ_ONCE(po->tp_tstamp)) without checking SOF_TIMESTAMPING_BIND_CLOCKID.
On loopback, when the uarg is not orphaned in __skb_tstamp_tx() (for
example under SOF_TIMESTAMPING_OPT_TSONLY or without TX_SOFTWARE),
loopback_xmit() passes the skb to __netif_rx() with the uarg still
attached, net_timestamp_check() stamps CLOCK_REALTIME into skb->tstamp,
and tpacket_ubuf_complete() then writes that CLOCK_REALTIME value into
the bound-clock TX_RING entry marked TP_STATUS_TS_SOFTWARE.

[ ... ]

> @@ -796,6 +822,24 @@ static void prb_flush_block(struct tpacket_kbdq_core=
 *pkc1,
>  #endif
>  }
> =20
> +/* A socket bound to a clock timestamps its blocks in that clock. */
> +static void packet_get_swtime(const struct packet_sock *po,
> +			      struct timespec64 *ts)
> +{
> +	const struct sock *sk =3D &po->sk;
> +	ktime_t kt;
> +
> +	if (!(READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID)) {
> +		ktime_get_real_ts64(ts);
> +		return;
> +	}
> +
> +	if (swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid), &kt))
> +		*ts =3D ktime_to_timespec64(kt);
> +	else
> +		*ts =3D (struct timespec64){};
> +}
> +

[Severity: Medium]
Is there missing memory ordering between sk_swtstamp_clockid and
sk_tsflags / SOCK_SWTSTAMP_RX?

sock_set_timestamping() writes sk->sk_swtstamp_clockid, sk->sk_tsflags,
and SOCK_SWTSTAMP_RX with plain WRITE_ONCE() and sock_valbool_flag()
without a release barrier.  Lockless readers in packet_get_swtime() and
tpacket_rcv() read sk_tsflags then sk_swtstamp_clockid with plain
READ_ONCE(), so on weakly-ordered architectures they can observe
SOF_TIMESTAMPING_BIND_CLOCKID set alongside a stale sk_swtstamp_clockid.

In addition, swtstamp_skb_time() loads sk_swtstamp_clockid before testing
sk_rx_clockid_bound(sk) with no read barrier, which can use the wrong
clock even on x86 during a transition from TX-only to RX clock binding:

CPU0 (setsockopt)                  CPU1 (softirq)
                                   swtstamp_skb_time()
                                     clockid =3D sk_swtstamp_clockid
                                       (old CLOCK_REALTIME)
sock_set_timestamping()
  sk_swtstamp_clockid =3D CLOCK_AUX0
  sk_tsflags =3D ...
  set SOCK_SWTSTAMP_RX
                                     sk_rx_clockid_bound(sk) =3D=3D true
                                     convert with CLOCK_REALTIME
                                       <-- wrong clock

Pairing a release store on the flag update with an acquire load before
reading sk_swtstamp_clockid would close both windows.

[ ... ]

> @@ -2251,6 +2298,8 @@ static int packet_rcv(struct sk_buff *skb, struct n=
et_device *dev,
>  	/* drop conntrack reference */
>  	nf_reset_ct(skb);
> =20
> +	swtstamp_resolve(skb, sk);
> +
>  	spin_lock(&sk->sk_receive_queue.lock);
>  	po->stats.stats1.tp_packets++;
>  	sock_skb_set_dropcount(sk, skb);

[Severity: Medium]
Does IP fragment reassembly via PACKET_FANOUT_FLAG_DEFRAG leave fragment
0's stale swtstamp on the reassembled skb?

packet_rcv_fanout() calls ip_check_defrag() before delivering the skb to
packet_rcv() or tpacket_rcv().  ip_frag_queue() saves each fragment's
tstamp and tstamp_type in inet_frag_queue and inet_frag_reasm_finish()
restores them, but skb->swtstamp is not saved, so skb_morph(skb, head) in
inet_frag_reasm_prepare() overwrites the completing fragment's swtstamp
with fragment 0's counter.

Bound-clock sockets then get fragment 0's arrival time instead of the
completing fragment's, and lose software timestamps altogether when
fragments arrive more than ~250 ms apart (past the two 125 ms snapshots
retained in swtstamp_slots).

[ ... ]

> @@ -2308,6 +2358,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct =
net_device *dev,
> =20
>  	sk =3D pt->af_packet_priv;
>  	po =3D pkt_sk(sk);
> +	bind_clockid =3D READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOC=
KID;
> =20
>  	if (!net_eq(dev_net(dev), sock_net(sk)))
>  		goto drop;

[Severity: Medium]
Should bind_clockid be loaded after the early drop checks instead of at
the top of tpacket_rcv()?

Loading sk->sk_tsflags here runs before net_eq(), run_filter(), and
__packet_rcv_has_room(), even though bind_clockid is not used until the
copy_thresh and timestamp paths.  In struct sock, sk_tsflags sits 20 bytes
before sk_wmem_alloc with no cacheline alignment between sock_write_rxtx
and sock_write_tx, so this fetches a TX-dirty cacheline on every
BPF-filtered drop and adds cross-CPU false sharing on bidirectional
RX_RING + TX_RING sockets.

> @@ -2365,7 +2416,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct =
net_device *dev,
>  		if (macoff + snaplen > po->rx_ring.frame_size) {
>  			if (READ_ONCE(po->copy_thresh) &&
>  			    atomic_read(&sk->sk_rmem_alloc) < sk->sk_rcvbuf) {
> -				if (skb_shared(skb)) {
> +				if (skb_shared(skb) || bind_clockid) {
>  					copy_skb =3D skb_clone(skb, GFP_ATOMIC);
>  				} else {
>  					copy_skb =3D skb_get(skb);
> @@ -2375,6 +2426,8 @@ static int tpacket_rcv(struct sk_buff *skb, struct =
net_device *dev,
>  					memset(&PACKET_SKB_CB(copy_skb)->sa.ll, 0,
>  					       sizeof(PACKET_SKB_CB(copy_skb)->sa.ll));
>  					skb_set_owner_r(copy_skb, sk);
> +					if (bind_clockid)
> +						_swtstamp_resolve(copy_skb, sk);
>  				}
>  			}
>  			snaplen =3D po->rx_ring.frame_size - macoff;

[Severity: Low]
Can the extra skb_clone() and second swtstamp_skb_time() call on the
PACKET_COPY_THRESH path be avoided?

When !skb_shared(skb), no other ptype handler shares skb and
tpacket_get_bound_timestamp() does not read skb->tstamp, so forcing
skb_clone() instead of skb_get() adds an unnecessary allocation.  In
addition, _swtstamp_resolve(copy_skb, sk) runs before ring room is
verified in packet_current_rx_frame(), and tpacket_get_bound_timestamp()
then runs swtstamp_skb_time() a second time on the same packet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D8
