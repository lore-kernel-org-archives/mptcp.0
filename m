Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262788;
	b=dAbFtP9c3FffcNq1jfoTlrFlhyXdZswUpU4G4/rhe1anhU/PwUfR/etU68pyoCCnv8g8
	 Bs0bsmIGVP6Tl+6LgYBYMdvI5tYKHYLMSKstGsYchdaOxwQiJxKPfsHbPzXO1aTDj5ofS
	 5tfnRNw/qLCIp03HFkTNk7HtVz0ifZX/gF1pMzEv8t+G2nTjNrGLIO4/SUwosRK56Pahq
	 ECQ+x8FN2Ad1tZcJ1OaNRfhbaca+0gB62mjIngEPOv/iyN91CRXr7kiLbjD7Lb/Q4W/YJ
	 wDKkXlQtWYT8oUBpKX+W5hKs8sO3caAreMq24X2OShV+HbxQ4+gJA2fsiQ9hRYgTQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wetVb3DWr657YQVQnwNJBcxzYSEAM2L7fguMEJosEd4=;
	b=NDxjnnjrL8wbczBHFVLUQr07tW2VOEPfBiVkvRLbBrKlF8V6U/sOWzkif/Eg+f+FU4qd
	 9mByz8dH9Ue6IGzBdMNrJ+FyaQ+J/GmqEcJNiF5qOa/UlZaHorY4CGAEAgP0AWk4AORl1
	 /SGw76GX2fuzp2WTrJh+Mc2mhMgqZcsmrVaHtuYHrnH15I5PZmKtfwdSvMr40m7UUVvv5
	 DKiMh1CCbMTg9zCZZhrhT5QqcBfQia9c7Eh7DzXd7qRrJUBou33iPhyKTNlHe2mlbPcjA
	 en8heI3OtVaX0TD52q/HF0ObUawdPnjgDb30oJB0ydBY3Xmiq11DuYpy9YA5DJxYlVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n5RC5xK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91871606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5RC5xK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE451F000DB;
	Sat, 26 Dec 2026 05:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262788;
	bh=wetVb3DWr657YQVQnwNJBcxzYSEAM2L7fguMEJosEd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5RC5xK/AuAxNFbxOlObIrlJqtMz0E0ZE/swYCVYN08uJWyQBxkDtjMTenDmcScSy
	 K0H9Rrsq3+ldJpDDFOt+MZmDFjA5vtT1XceO8gZTKrOnVXlRikfg/O33c6uzkzKnGG
	 JoBX1NsWraADxmed5FfpOSKejcET+ZXN/+cJt+kh1llrweC9ulKm3PmEaKNH4CstwJ
	 Mng+KH8rghg1XQwdfKNH3b0YDvBFAFGQV/MDsA/xd6c+srhKRMRmuBfSJVjA9+mIpz
	 qCqv9lwLnSB/rwg2IbzKbjkgRiyeoPp+2MTOopggvax0Yr65YE9bUhH3yZn1OVCJnA
	 kWvbTbUsB8YhQ==
Message-ID: <sashiko-outbox-288665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 04/10] net: Add clock registry and counter
 conversion for software timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-4-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-4-c90526c21bd4@intel.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] net: swtstamp_skb_time() passes newer snapshots to crosststamp
  interpolation
- [Medium] net: sk_swtstamp_clockid in sock_read_rxtx shifts struct sock
  cachelines
- [Medium] net: swtstamp_find_slot() accepts CLOCK_AUX when
  CONFIG_POSIX_AUX_CLOCKS=3Dn
- [Medium] net: swtstamp_slots snapshots not invalidated across suspend
  and resume
- [Medium] net: swtstamp_add_clockid() fast path bypasses clock validity
  checks
- [Medium] net: unordered sk_swtstamp_clockid read in
  swtstamp_skb_time()
- [Medium] net: global spin_lock_irqsave() and extra clock reads in
  swtstamp_skb_time()
- [Medium] net: cacheline false sharing in unaligned swtstamp_slots[]
  array
- [Medium] net: swtstamp_cycles() breaks 64-bit wraparound and cross-CPU
  skew
- [Low] net: unordered loads in swtstamp_fill_now() race with
  setsockopt()
- [Low] net: TOCTOU race testing sk_rx_clockid_bound() twice in
  _swtstamp_resolve()
--

commit 9e6b5e403881a313c36e3277398caa317bb47a9f
Author: Christopher S M Hall <christopher.s.hall@intel.com>

net: Add clock registry and counter conversion for software timestamps

This commit adds per-clock snapshot tracking for CLOCK_REALTIME and
CLOCK_AUX0..CLOCK_AUX7 along with helpers to reconstruct 64-bit
clocksource counters from skb->swtstamp and convert them to ktime_t for
clock-bound sockets.

> diff --git a/include/net/sock.h b/include/net/sock.h
> index cf1aa5750cb6c..becd703def35f 100644
> --- a/include/net/sock.h
> +++ b/include/net/sock.h

[ ... ]

> @@ -471,6 +473,7 @@ struct sock {
>  #if IS_ENABLED(CONFIG_INET_PSP)
>  	struct psp_assoc __rcu	*psp_assoc;
>  #endif
> +	clockid_t		sk_swtstamp_clockid;
>  	__cacheline_group_end(sock_read_rxtx);
> =20
>  	__cacheline_group_begin(sock_write_rxtx);

[Severity: Medium]
Does placing sk_swtstamp_clockid in sock_read_rxtx shift struct sock
cachelines and introduce false sharing with sk_lock?

On default 64-bit builds where CONFIG_INET_PSP=3Dn, sock_read_rxtx ends on
a cacheline boundary right before 8-byte-aligned sk_lock.  Adding 4-byte
sk_swtstamp_clockid here creates a 4-byte alignment hole, puts
sk_swtstamp_clockid on the same cacheline as write-hot sk_lock,
sk_reserved_mem, and sk_forward_alloc, and shifts sock_write_rxtx and all
following fields forward by 8 bytes (pushing sk_wmem_queued and
sk_wmem_alloc across the next cacheline boundary and growing struct sock
and embedding structs like struct inet_sock and struct tcp_sock by 8
bytes).

Moving sk_swtstamp_clockid outside the hot cacheline groups, alongside
sk_bind_phc or sk_clockid, would avoid the shift and false sharing.

[ ... ]

> +/*
> + * Stand-in from the bound clock when the stack synthesizes a missing
> + * CLOCK_REALTIME stamp, unless a captured counter failed to convert.
> + */
> +static inline bool swtstamp_fill_now(const struct sk_buff *skb, struct s=
ock *sk,
> +				     ktime_t *kt)
> +{
> +	if (skb->swtstamp.cs_id && sk_rx_clockid_bound(sk))
> +		return false;
> +
> +	return swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid), kt);
> +}

[Severity: Low]
Can swtstamp_fill_now() race with a concurrent setsockopt(SO_TIMESTAMPING)
and synthesize a bound-clock timestamp when skb->swtstamp.cs_id is
non-zero?

Lockless callers such as udp_recvmsg() -> __sock_recv_timestamp() call
swtstamp_fill_now() without lock_sock(sk).  Because sk_rx_clockid_bound()
and READ_ONCE(sk->sk_swtstamp_clockid) are separate unordered loads, and
sock_set_timestamping() clears SOCK_SWTSTAMP_RX on unbind without
resetting sk_swtstamp_clockid:

CPU0 (udp_recvmsg)                CPU1 (setsockopt)
__sock_recv_timestamp()
  reads tsflags (BIND_CLOCKID)
                                  sock_set_timestamping()
                                    clears sk_tsflags & SOCK_SWTSTAMP_RX
                                    (sk_swtstamp_clockid still CLOCK_AUX0)
  swtstamp_fill_now()
    sk_rx_clockid_bound() =3D=3D false
    swtstamp_clock_now(CLOCK_AUX0)  <-- synthesizes stand-in stamp

A concurrent bind or rebind can hit the same window if CPU0 sees
sk_rx_clockid_bound(sk) false and then loads the newly written
CLOCK_AUX0, synthesizing a stand-in timestamp instead of returning false.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 696fbb8ee6200..7ceee93d59549 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -2505,6 +2505,247 @@ static inline void net_timestamp_set(struct sk_bu=
ff *skb)

[ ... ]

> +struct swtstamp_slot {
> +	atomic_t			users;
> +	spinlock_t			lock;	/* protects snap[] */
> +	/* snap[0] is the newest, snap[1] the one before it. */
> +	struct system_time_snapshot	snap[2];
> +};
> +
> +static struct swtstamp_slot swtstamp_slots[SWTSTAMP_SLOTS] =3D {
> +	[0 ... SWTSTAMP_SLOTS - 1] =3D {
> +		.lock =3D __SPIN_LOCK_UNLOCKED(swtstamp_slots),
> +	},
> +};

[Severity: Medium]
Does the unaligned layout of struct swtstamp_slot cause intra-slot and
inter-slot cacheline false sharing in swtstamp_slots[]?

On 64-bit builds without lock debugging, struct system_time_snapshot is
48 bytes, making struct swtstamp_slot 104 bytes with users, lock, snap[0],
and the first 8 bytes of snap[1] all in the same 64-byte cacheline.
Socket clone and destruct updates to users via swtstamp_get_clockid() and
swtstamp_del_clockid() then bounce the cacheline holding lock and snap[0]
for RX CPUs doing fallback conversion.

Because struct swtstamp_slot lacks ____cacheline_aligned_in_smp, adjacent
104-byte slots also straddle cacheline boundaries, sharing a cacheline
between slot N's snap[1] and slot N+1's users, lock, and snap[0].
Cacheline-aligning struct swtstamp_slot and separating users from the
snapshot data would eliminate both.

[ ... ]

> +static struct swtstamp_slot *swtstamp_find_slot(clockid_t clockid)
> +{
> +	switch (clockid) {
> +	case CLOCK_REALTIME:
> +		return &swtstamp_slots[0];
> +	case CLOCK_AUX ... CLOCK_AUX_LAST:
> +		return &swtstamp_slots[1 + clockid - CLOCK_AUX];
> +	default:
> +		return NULL;
> +	}
> +}
> +
> +bool swtstamp_clockid_valid(clockid_t clockid)
> +{
> +	return swtstamp_find_slot(clockid);
> +}

[Severity: Medium]
Should swtstamp_find_slot() reject CLOCK_AUX..CLOCK_AUX_LAST when
CONFIG_POSIX_AUX_CLOCKS is disabled?

Elsewhere in the kernel (clockid_is_aux_clock() and posix_clocks[]),
auxiliary clocks are gated on CONFIG_POSIX_AUX_CLOCKS and ktime_get_aux()
is stubbed to return false when disabled.  Accepting CLOCK_AUX here lets
TX-only SOF_TIMESTAMPING_BIND_CLOCKID sockets bind to an auxiliary clock
and then silently drop all TX software timestamps, while RX bindings fall
through to ktime_get_snapshot_id() and return -ENODEV instead of -EINVAL.

> +static int swtstamp_snapshot(struct swtstamp_slot *slot, clockid_t clock=
id,
> +			     bool restart)
> +{
> +	struct system_time_snapshot snap;
> +	unsigned long flags;
> +
> +	ktime_get_snapshot_id(clockid, &snap);
> +
> +	spin_lock_irqsave(&slot->lock, flags);
> +	if (snap.valid) {
> +		slot->snap[1] =3D restart ? (struct system_time_snapshot){} :
> +					  slot->snap[0];
> +		slot->snap[0] =3D snap;
> +	} else {
> +		slot->snap[0].valid =3D false;
> +		slot->snap[1].valid =3D false;
> +	}
> +	spin_unlock_irqrestore(&slot->lock, flags);
> +
> +	if (!snap.valid)
> +		return -ENODEV;
> +
> +	return snap.cs_id =3D=3D CSID_GENERIC ? -EOPNOTSUPP : 0;
> +}

[ ... ]

> +int swtstamp_add_clockid(clockid_t clockid)
> +{
> +	struct swtstamp_slot *slot =3D swtstamp_find_slot(clockid);
> +	int err;
> +
> +	if (!slot)
> +		return -EINVAL;
> +
> +	/* The key is on and the work is armed while the clock has users. */
> +	if (atomic_inc_not_zero(&slot->users))
> +		return 0;

[Severity: Medium]
Does the atomic_inc_not_zero() fast path in swtstamp_add_clockid() bypass
clock validity checks when another socket already holds a reference to
the slot?

If an auxiliary clock is disabled at runtime or the clocksource degrades
to CSID_GENERIC while an unrelated socket keeps slot->users non-zero,
swtstamp_update() discards the -ENODEV or -EOPNOTSUPP error from
swtstamp_snapshot(), and new swtstamp_add_clockid() callers return 0 on
the fast path instead of failing with -ENODEV or -EOPNOTSUPP.

Also, when snap.valid is true and snap.cs_id =3D=3D CSID_GENERIC,
swtstamp_snapshot() still stores a valid snapshot into slot->snap[0]
before returning -EOPNOTSUPP rather than invalidating slot->snap[].

[ ... ]

> +static void swtstamp_update(struct work_struct *work)
> +{
> +	bool busy =3D false;
> +	int i;
> +
> +	mutex_lock(&swtstamp_lock);
> +
> +	for (i =3D 0; i < SWTSTAMP_SLOTS; i++) {
> +		struct swtstamp_slot *slot =3D &swtstamp_slots[i];
> +
> +		if (!atomic_read(&slot->users))
> +			continue;
> +
> +		busy =3D true;
> +		swtstamp_snapshot(slot, i ? CLOCK_AUX + i - 1 : CLOCK_REALTIME,
> +				  false);
> +	}

[Severity: Medium]
Are the cached snapshots in swtstamp_slots[] invalidated across system
suspend and resume?

timekeeping_resume() rebases tkr_mono.cycle_last without incrementing
cs_was_changed_seq, so pre-suspend snapshots remain valid for up to 125 to
250 ms after resume and are accepted by get_device_system_crosststamp().
On a nonstop clocksource (such as nonstop TSC across s2idle),
total_history_cycles includes the suspend duration while
CLOCK_MONOTONIC_RAW freezes during suspend, causing
adjust_historical_crosststamp() to scale the correction by the wrong
ratio and produce a silently wrong RX timestamp.

On a clocksource whose counter resets across suspend, history->cycles >
interval_start underflows total_history_cycles and either corrupts or
drops the timestamp.

[ ... ]

> +/* Add back the counter bits above the ones stored in the skb. */
> +static u64 swtstamp_cycles(u64 stamp)
> +{
> +	const u64 mask =3D GENMASK_ULL(SWTSTAMP_CYCLES_BITS - 1, 0);
> +	struct system_counterval_t now;
> +	u64 high;
> +
> +	ktime_get_system_counterval(&now);
> +	high =3D now.cycles & ~mask;
> +	/* The stamp is older than now, so smaller low bits mean they wrapped. =
*/
> +	if (high && (now.cycles & mask) < stamp)
> +		high -=3D BIT_ULL(SWTSTAMP_CYCLES_BITS);
> +
> +	return high | stamp;
> +}

[Severity: Medium]
Can swtstamp_cycles() misreconstruct the 64-bit counter on 64-bit
wraparound or small cross-CPU counter skew?

Gating the borrow on high skips subtracting BIT_ULL(SWTSTAMP_CYCLES_BITS)
when a 64-bit counter wraps from 0xffffffffffffff00 to 0x100, returning
0x0fffffffffffff00 instead of 0xffffffffffffff00 and causing
get_device_system_crosststamp() to drop the timestamp even though
timestamp_in_interval() handles 64-bit wraparound.

Conversely, when high is non-zero and another CPU's clocksource read lags
slightly behind the ingress CPU (as can happen on x86 TSC or kvm-clock),
(now.cycles & mask) < stamp mistakes a small backward skew for a full
2^60 wrap and subtracts BIT_ULL(60), corrupting the counter and dropping
the timestamp.

Computing a signed 60-bit delta via sign_extend64(now.cycles - stamp,
SWTSTAMP_CYCLES_BITS - 1) and returning now.cycles - delta handles both
wraparound across zero and small cross-CPU skew in either direction.

> +bool swtstamp_skb_time(const struct sk_buff *skb, struct sock *sk, ktime=
_t *kt)
> +{
> +	clockid_t clockid =3D READ_ONCE(sk->sk_swtstamp_clockid);
> +	struct system_device_crosststamp xtstamp =3D {};
> +	struct system_time_snapshot history[2];
> +	struct system_counterval_t counterval;
> +	struct swtstamp_slot *slot;
> +	unsigned long flags;
> +	int err, i;
> +
> +	slot =3D swtstamp_find_slot(clockid);
> +	if (!sk_rx_clockid_bound(sk) || !slot || !skb->swtstamp.cs_id)
> +		return false;

[Severity: Medium]
Can swtstamp_skb_time() pair a stale sk_swtstamp_clockid with a newly set
SOCK_SWTSTAMP_RX flag and convert the packet into the wrong clock?

Lockless RX paths such as tcp_v4_rcv() and udp_queue_rcv_skb() call
swtstamp_skb_time() without lock_sock(sk).  Because sk_swtstamp_clockid
is loaded before testing sk_rx_clockid_bound(sk) with no acquire/release
ordering against sock_set_timestamping(), a concurrent transition from a
TX-only CLOCK_REALTIME socket to CLOCK_AUX0 can interleave:

CPU0 (RX softirq)                 CPU1 (setsockopt)
swtstamp_skb_time()
  clockid =3D CLOCK_REALTIME
                                  sock_set_timestamping()
                                    sk_swtstamp_clockid =3D CLOCK_AUX0
                                    set SOCK_SWTSTAMP_RX
  sk_rx_clockid_bound() =3D=3D true
  converts using CLOCK_REALTIME  <-- wrong clock domain

On weakly ordered architectures, even an initially unbound socket can
reorder these loads and stores without acquire/release ordering.

> +	err =3D get_device_system_crosststamp(swtstamp_get_time_fn, &counterval,
> +					    NULL, &xtstamp);
> +	if (err =3D=3D -EINVAL) {
> +		/* The stamp is older than the current timekeeping interval. */
> +		spin_lock_irqsave(&slot->lock, flags);
> +		memcpy(history, slot->snap, sizeof(history));
> +		spin_unlock_irqrestore(&slot->lock, flags);

[Severity: Medium]
Does acquiring a global per-clock spin_lock_irqsave() and performing
multiple clocksource reads per packet hurt multi-core RX scalability for
bound sockets?

Every packet whose ingress counter predates tk->tkr_mono.cycle_last (for
example, crossing a tick boundary under GRO, RPS, or NAPI batching) takes
this -EINVAL fallback and acquires the single global slot->lock with
hardirqs disabled across all RX CPUs just to copy 96 bytes of snapshots
updated only every 125 ms.  A seqcount_t or seqcount_latch_t would allow
lockless reads here.

Every bound RX packet also performs an extra hardware clocksource read in
swtstamp_cycles() via ktime_get_system_counterval(), another inside
get_device_system_crosststamp(), and up to two more in the -EINVAL
fallback loop.

> +		for (i =3D 0; err =3D=3D -EINVAL && i < ARRAY_SIZE(history); i++) {
> +			if (!history[i].valid)
> +				continue;
> +			err =3D get_device_system_crosststamp(swtstamp_get_time_fn,
> +							    &counterval,
> +							    &history[i],
> +							    &xtstamp);
> +		}
> +	}

[Severity: High]
Can passing history[0] to get_device_system_crosststamp() corrupt or drop
RX timestamps whenever a snapshot was taken inside the current
timekeeping interval?

swtstamp_update() and swtstamp_add_clockid() capture snap[0] at the
current counter value, so history[0].cycles > tk->tkr_mono.cycle_last
(interval_start) until the next timekeeping tick advances cycle_last.
When a packet captured before interval_start hits the -EINVAL fallback
during that window, swtstamp_skb_time() passes history[0] with
history[0].cycles > interval_start and syscnt_cycles < interval_start:

kernel/time/timekeeping.c:timestamp_in_interval() {
	if (ts >=3D start && ts <=3D end)
		return true;
	if (start > end && (ts >=3D start || ts <=3D end))
		return true;
	return false;
}

Because start (history[0].cycles) > end (interval_start) and ts <=3D end,
timestamp_in_interval() treats the inverted order as a 64-bit wraparound
and returns true.  get_device_system_crosststamp() then underflows
total_history_cycles =3D cycles - history_begin->cycles to ~2^64, and
adjust_historical_crosststamp() wraps the negative ktime_sub() deltas to
~2^64 as well.

On >1 GHz clocksources (such as x86 TSC), scale64_check_overflow()
succeeds with corr_raw =3D corr_sys =3D partial_history_cycles (treating raw
cycles as nanoseconds), silently returning a corrupted timestamp instead
of trying history[1]; this also fabricates timestamps for packets older
than both snapshots.  On <1 GHz clocksources (such as ARM64
arch_sys_counter), scale64_check_overflow() returns -EOVERFLOW, exiting
the "err =3D=3D -EINVAL" loop without trying the valid snapshot in history[=
1].

[ ... ]

> +void _swtstamp_resolve(struct sk_buff *skb, struct sock *sk)
> +{
> +	ktime_t kt;
> +
> +	skb->tstamp =3D swtstamp_skb_time(skb, sk, &kt) ? kt : 0;
> +	/* Not a delivery time; the clock is sk->sk_swtstamp_clockid. */
> +	skb->tstamp_type =3D SKB_CLOCK_REALTIME;
> +	/* Nothing was taken for this socket, so a stamp may be filled in later=
. */
> +	if (!sk_rx_clockid_bound(sk))
> +		skb->swtstamp =3D (struct skb_swtstamp){};
> +}

[Severity: Low]
Can testing sk_rx_clockid_bound(sk) twice in _swtstamp_resolve() leave
skb->swtstamp set when conversion was never attempted?

If a TX-only bound socket receives a packet carrying skb->swtstamp
(because another socket enabled swtstamp_needed_key) while setsockopt()
concurrently enables RX timestamping:

CPU0 (RX softirq)                 CPU1 (setsockopt)
_swtstamp_resolve()
  swtstamp_skb_time()
    !sk_rx_clockid_bound() -> false
  skb->tstamp =3D 0
                                  set SOCK_SWTSTAMP_RX
  if (!sk_rx_clockid_bound())  <-- now true, skips clearing skb->swtstamp

Leaving skb->swtstamp.cs_id non-zero with skb->tstamp =3D=3D 0 causes
swtstamp_fill_now() to assume conversion failed and suppress the fallback
timestamp (yielding a missing timestamp or -ENOENT from SIOCGSTAMP).
Sampling sk_rx_clockid_bound(sk) once in _swtstamp_resolve() avoids the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D4
