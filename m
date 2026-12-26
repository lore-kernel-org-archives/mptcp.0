Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262789;
	b=j1pOuJ6g+uPAsvL5DAmotSHUSS3C2CgTEWfRpaA/wMljP4wWAPoqL1lZKyuyHglhzCCL
	 V93A786E2TRB6W1dEVPVqXwF4zLuZil5Q5RlfC1pyjQLtvhtZUL9vJinjwMHnpgOGjRvt
	 fGW6+6uAPR8n7gi4Dwf0JfK8svAPNUrexGYQMHCv/HXoVEwAGnFV7jSv+GSBRFR7bHPML
	 uR8miHBiwJIpzj2JD/Dt5mE3ji1Cb0HuKSi2sTQyx9eAav/jxmQwGHKJcGINL12TWsUS+
	 5bE6VDxwXLj9nOE0hD2iGklSiTT/qomk/lSr/NXRgk08Np+fjSv6kFTzAGKrj9DI0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j08QFlQXHcvlUVTSsTmeudbuai1OH41N37E8lfMFYnI=;
	b=o+BXTiRR8P6j4vTztLxouO3ocBBkV1sCtUdIVF/Ny6PZQ9cOQUtuM/A0EG1QvOwHFSlq
	 2RXp4xJdw3iILJhaIcw45bVMnb5kkiCx3iTsqX/h8wul7T0NxSamu0FCRjyhPBwQ0zUNq
	 V0AytUte10+Wlumdta1V35kNoBeJiHyuRpQF6iKBH0zScriEvPm5N5vM14iVx87RREObP
	 Q50Q/oeP412KH/pvvZlxtdAtwMuoKFEa/pLcPjIUBfirTrxnis6+sJq5WzT9epxn/nNVg
	 +NzBQMSuE7AR+VfwVg0fcAhgVdIAd9TAu9IPJrEmhoZ1yNJwf5Gl5w+9fp7Khtq8A0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3hXjE4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F4F606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3hXjE4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 790E21F000D9;
	Sat, 26 Dec 2026 05:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262789;
	bh=j08QFlQXHcvlUVTSsTmeudbuai1OH41N37E8lfMFYnI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l3hXjE4Aoan6yARr6wrXuzgehWOBwMa0ukTE7OwmfBe3gVU1vGbPVQnjCMw0OSLtO
	 EROkwObpHgzMMtnRXjKEwYHR8A4Zc8JGB2rrst45oktVSwe4jkpVMRIZyyUr4PutFK
	 Y4PJgpd8wLeQ0kAhU9/jM7XatEQ8r2raW6dnCV+jn/OcsOH+wRY/8unA1q4FPeFmyk
	 P1mbFtYQ5mzA/aSahZzL+XB++tYGlTl4XPSs2vL+2P3eFSpEK4WQliTsE6cKtHyaEQ
	 DtvThn4Fa7N3y1I+kUekoj0gLwwXy/xGW7GcMVwNofL/ptfW52ddPu8VVPOvAWV0X6
	 JYf21z9OpsmHw==
Message-ID: <sashiko-outbox-288668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 07/10] inet: Support
 SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and RAW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-7-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-7-c90526c21bd4@intel.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: swtstamp_resolve() unconditionally reads dirty
  sock_write_rxtx cacheline
- [High] mptcp: new and joined subflows miss
  SOF_TIMESTAMPING_BIND_CLOCKID sync
- [Medium] net: ordering race in swtstamp_skb_time() resolves RX stamps
  with wrong clockid
- [Medium] net: double-read TOCTOU in _swtstamp_resolve() suppresses
  fallback RX stamps
- [Medium] net: sk_clone() races with sock_set_timestamping() on
  listening sockets
- [Medium] net: swtstamp_skb_time() takes global slot->lock on RX
  softirq path
- [Medium] net: ip_icmp_error() and ipv6_icmp_error() bypass
  swtstamp_resolve()
- [Medium] net: ipmr/ip6mr cache reports bypass swtstamp_resolve() on
  RAW sockets
- [Medium] tcp: swtstamp_resolve() before tcp_check_req() corrupts
  req_stolen retries
- [Medium] udp: swtstamp_resolve() before encap_rcv() corrupts inner
  packet timestamps
--

commit dac7252c15295ce26a2e91d214a2764c8453727c
Author: Christopher S M Hall <christopher.s.hall@intel.com>

inet: Support SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and RAW

This commit enables SOF_TIMESTAMPING_BIND_CLOCKID for AF_INET and
AF_INET6 TCP, UDP, MPTCP, and RAW sockets, and calls swtstamp_resolve()
in the corresponding IPv4 and IPv6 receive paths.

> diff --git a/net/core/sock.c b/net/core/sock.c
> index da22af4d47420..7c30f9c6fe647 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -912,6 +912,13 @@ static int sock_timestamping_bind_phc(struct sock *s=
k, int phc_index)
>  static bool sock_bind_clockid_capable(const struct sock *sk)
>  {
>  	switch (sk->sk_family) {
> +	case AF_INET:
> +	case AF_INET6:
> +		/* Only protocols that resolve the bound clock on receive. */
> +		return sk->sk_type =3D=3D SOCK_RAW ||
> +		       sk->sk_protocol =3D=3D IPPROTO_TCP ||
> +		       sk->sk_protocol =3D=3D IPPROTO_UDP ||
> +		       sk->sk_protocol =3D=3D IPPROTO_MPTCP;
>  	default:
>  		return false;
>  	}

[Severity: High]
Does enabling IPPROTO_MPTCP here work when SO_TIMESTAMPING is set before
connect() or listen(), or when new MP_JOIN subflows are added?

An MPTCP socket creates its first subflow lazily in __mptcp_nmpc_sk(),
and mptcp_setsockopt_sol_socket_timestamping() only walks existing
subflows on msk->conn_list.  sync_socket_options() does not copy
sk_tsflags, sk_swtstamp_clockid, SOCK_SWTSTAMP_RX, or SOCK_TIMESTAMP*
state to newly created or joined subflows (and
mptcp_setsockopt_sol_socket_tstamp() also drops sock_set_timestamp()
errors without syncing future subflows).

On an unsynced subflow, swtstamp_resolve() in tcp_v4_rcv() / tcp_v6_rcv()
sees SOF_TIMESTAMPING_BIND_CLOCKID unset, so the MPTCP socket either
loses software RX timestamps or silently reports CLOCK_REALTIME
timestamps when bound to another clock.

[Severity: Medium]
Can sk_clone() race with sock_set_timestamping() on a listening TCP or
MPTCP socket and leave the child with mismatched timestamping state?

sock_copy() runs in softirq without lock_sock(osk) and copies sk_flags
(before sk_dontcopy_begin) separately from sk_swtstamp_clockid and
sk_tsflags (after sk_dontcopy_end):

CPU0 (setsockopt)                 CPU1 (softirq, 3WHS)
sock_set_timestamping(osk, ...)   sk_clone(osk, ...)
                                    memcpy(nsk, osk, ...dontcopy_begin)
                                      (sees SOCK_SWTSTAMP_RX =3D 0)
  sk_swtstamp_clockid =3D clockid
  sk_tsflags =3D ...BIND_CLOCKID...
  SOCK_SWTSTAMP_RX =3D 1
                                    unsafe_memcpy(&nsk->sk_dontcopy_end, ..=
.)
                                      (sees BIND_CLOCKID) <-- torn state

Similarly, if the listener unbinds between sock_copy() and
swtstamp_get_clockid() in sk_clone(), clearing only SOCK_SWTSTAMP_RX
leaves SOF_TIMESTAMPING_BIND_CLOCKID | SOF_TIMESTAMPING_RX_SOFTWARE in
newsk->sk_tsflags while swtstamp_skb_time() permanently drops all RX
software timestamps on the accepted child.

[Severity: Medium]
Will swtstamp_skb_time() serialize multi-CPU RX softirqs on slot->lock
once TCP, UDP, and RAW sockets can bind a clockid?

Whenever an skb captured before a timekeeping tick boundary is resolved
after the tick (for example after NAPI batching or GRO),
get_device_system_crosststamp() returns -EINVAL and swtstamp_skb_time()
takes the global per-clockid spin_lock_irqsave(&slot->lock, flags) to
copy slot->snap[].  In addition, struct swtstamp_slot packs atomic_t
users next to lock and snap[], so connection churn on bound TCP listeners
dirties the same cacheline.

Reading slot->snap[] locklessly with a seqcount or RCU and keeping users
on a separate cacheline would avoid softirq contention across CPUs.

[Severity: Medium]
Should ip_icmp_error() and ipv6_icmp_error() also call swtstamp_resolve()
before sock_queue_err_skb()?

Both functions clone the incoming ICMP skb, preserving skb->tstamp and
skb->swtstamp, and queue it directly to sk->sk_error_queue.  When
userspace reads MSG_ERRQUEUE on a clockid-bound socket,
__sock_recv_timestamp() either reports an unresolved CLOCK_REALTIME
timestamp if netstamp_needed_key is active elsewhere, or drops the
software RX timestamp altogether because swtstamp_fill_now() sees
skb->swtstamp.cs_id !=3D 0.

> diff --git a/net/ipv4/raw.c b/net/ipv4/raw.c
> index f33a9dfc53099..6715e010422ad 100644
> --- a/net/ipv4/raw.c
> +++ b/net/ipv4/raw.c
> @@ -306,6 +306,7 @@ static int raw_rcv_skb(struct sock *sk, struct sk_buf=
f *skb)
> =20
>  	/* Charge it to the socket. */
> =20
> +	swtstamp_resolve(skb, sk);
>  	ipv4_pktinfo_prepare(sk, skb, true);
>  	reason =3D sock_queue_rcv_skb_reason(sk, skb);
>  	if (reason) {

[Severity: Medium]
Do multicast routing whole-packet upcalls in ipmr_cache_report() and
ip6mr_cache_report() bypass swtstamp_resolve()?

Those sockets are SOCK_RAW sockets enabled by sock_bind_clockid_capable(),
but IGMPMSG_WHOLEPKT / MRT6MSG_WHOLEPKT upcalls clone the packet via
skb_realloc_headroom() and enqueue it directly with sock_queue_rcv_skb()
/ sock_queue_rcv_skb_reason() instead of going through raw_rcv_skb() or
rawv6_rcv_skb().  A clockid-bound mroute socket will then either see
CLOCK_REALTIME timestamps or drop software RX timestamps.

> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index ff8022a05bac3..b508af15b1481 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -2224,6 +2224,7 @@ int tcp_v4_rcv(struct sk_buff *skb)
>  		if (!drop_reason) {
>  			th =3D (const struct tcphdr *)skb->data;
>  			iph =3D ip_hdr(skb);
> +			swtstamp_resolve(skb, sk);
>  			tcp_v4_fill_cb(skb, iph, th);
>  			nsk =3D tcp_check_req(sk, skb, req, false, &req_stolen,
>  					    &drop_reason);

[Severity: Medium]
Can calling swtstamp_resolve() before tcp_check_req() corrupt timestamps
when tcp_check_req() sets req_stolen and retries at lookup:?

_swtstamp_resolve() overwrites skb->tstamp and zeroes skb->swtstamp when
the listener is not RX-bound (for example, TX-only BIND_CLOCKID), and
tcp_v4_restore_cb() only restores skb->cb before jumping back to lookup:.
If the accepted child socket has already changed its timestamping
configuration, the retried lookup either delivers the listener's clockid
timestamp or loses the RX timestamp.  The same issue exists in
tcp_v6_rcv(), and the nsk =3D=3D sk fallthrough to process: also resolves
twice.

Resolving against nsk inside the nsk !=3D sk branch before
tcp_child_process() (and updating TCP_SKB_CB(skb)->has_rxtstamp) would
avoid mutating skb prior to a retry.

> @@ -2291,6 +2292,7 @@ int tcp_v4_rcv(struct sk_buff *skb)
> =20
>  	th =3D (const struct tcphdr *)skb->data;
>  	iph =3D ip_hdr(skb);
> +	swtstamp_resolve(skb, sk);
>  	tcp_v4_fill_cb(skb, iph, th);
>  	TCP_SKB_CB(skb)->tcp_tw_isn =3D isn;
> =20

[Severity: High]
Does calling swtstamp_resolve() unconditionally here (and in tcp_v6_rcv(),
udp_queue_rcv_skb(), udpv6_queue_rcv_skb(), raw_rcv_skb(), and
rawv6_rcv_skb()) introduce cross-CPU cacheline bouncing on
sock_write_rxtx even when SOF_TIMESTAMPING_BIND_CLOCKID is unused?

swtstamp_resolve() unconditionally reads sk->sk_tsflags, which shares the
sock_write_rxtx cacheline group with sk_lock and sk_forward_alloc.  That
pulls a heavily dirtied cacheline into lockless RX paths that previously
avoided it: TCP_LISTEN SYN handling (contending with inet_csk_accept()
dirtying sk_lock), UDP RX before encap_rcv() and the per-NUMA
udp_prod_queue path (contending with sk_forward_alloc), and RAW RX.

Gating swtstamp_resolve() with a static_branch_unlikely() key or a
read-mostly sk_flags bit would keep the common path off sock_write_rxtx.

[Severity: Medium]
Can swtstamp_skb_time() resolve an RX timestamp against the wrong clockid
when racing with sock_set_timestamping()?

swtstamp_resolve() runs without lock_sock(sk) on all of these RX paths,
and swtstamp_skb_time() reads sk->sk_swtstamp_clockid before checking
sk_rx_clockid_bound(sk).  If a TX-only bound socket is rebound for RX
with a new clockid, RX softirq can convert using the old clockid on any
architecture:

CPU0 (sock_set_timestamping)      CPU1 (softirq RX)
                                  swtstamp_skb_time()
                                    clockid =3D READ_ONCE(sk_swtstamp_clock=
id)
                                      (reads clockid_old)
  sk_swtstamp_clockid =3D new
  sk_tsflags =3D ...
  SOCK_SWTSTAMP_RX =3D 1
                                    if (!sk_rx_clockid_bound(sk) ...)
                                      (sees true)
                                    convert with clockid_old <-- wrong clock

On weakly-ordered architectures, the lack of release/acquire ordering
between sock_set_timestamping() and swtstamp_skb_time() also allows an
initial RX bind to observe SOCK_SWTSTAMP_RX set while still reading
sk_swtstamp_clockid =3D=3D 0 (CLOCK_REALTIME).

[Severity: Medium]
Can the double read of sk_rx_clockid_bound(sk) in _swtstamp_resolve()
suppress fallback RX timestamps when RX timestamping is enabled
concurrently?

sock_set_timestamping() sets SOF_TIMESTAMPING_BIND_CLOCKID in sk_tsflags
before setting SOCK_SWTSTAMP_RX (and sock_swtstamp_rx_get() sets it on a
TX-only bound socket):

CPU0 (sock_set_timestamping)      CPU1 (softirq RX)
  sk_tsflags =3D ...BIND_CLOCKID
                                  _swtstamp_resolve()
                                    swtstamp_skb_time()
                                      sk_rx_clockid_bound(sk) -> false
                                    skb->tstamp =3D 0
  SOCK_SWTSTAMP_RX =3D 1
                                    if (!sk_rx_clockid_bound(sk))
                                      (false; swtstamp kept) <-- TOCTOU

The skb is queued with skb->tstamp =3D=3D 0 and non-zero skb->swtstamp.cs_i=
d,
so swtstamp_fill_now() later treats it as a failed conversion and drops
the fallback timestamp (returning -ENOENT for SIOCGSTAMP[NS]).  Checking
sk_rx_clockid_bound(sk) once in _swtstamp_resolve() would avoid this.

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index 10fb54148d743..71d44aab07575 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -2497,6 +2497,7 @@ static int udp_queue_rcv_skb(struct sock *sk, struc=
t sk_buff *skb)
>  	struct sk_buff *next, *segs;
>  	int ret;
> =20
> +	swtstamp_resolve(skb, sk);
>  	if (likely(!udp_unexpected_gso(sk, skb)))
>  		return udp_queue_rcv_one_skb(sk, skb);
> =20

[Severity: Medium]
Can calling swtstamp_resolve() before encap_rcv() corrupt RX timestamps
on inner packets decapsulated through a UDP tunnel socket?

A UDP socket can enable both UDP_ENCAP (for example, ESP-in-UDP) and
SOF_TIMESTAMPING_BIND_CLOCKID.  Calling swtstamp_resolve() here mutates
skb->tstamp (and clears skb->swtstamp if the outer socket is TX-only)
before udp_queue_rcv_one_skb() invokes encap_rcv().  When encap_rcv()
resubmits the skb to an inner protocol or re-injects it via
gro_cells_receive(), inner sockets receive the outer socket's bound-clock
timestamp instead of CLOCK_REALTIME, or lose their RX timestamp.  The
same applies to udpv6_queue_rcv_skb().

Since __copy_skb_header() already copies skb->swtstamp during GSO
segmentation, resolving inside udp_queue_rcv_one_skb() and
udpv6_queue_rcv_one_skb() after encap_rcv() would avoid mutating
decapsulated packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D7
