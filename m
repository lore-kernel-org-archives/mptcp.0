Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262789;
	b=qwYT3wu+3X6Gwe8CTzMpJ5Mk1YAYOtdbLzqiWMJkr3AMQeMk5gsAgIOhJXj9XLPTu0g0
	 Y+OSugTRSl5L5j8Ec2SPCIDHZAWfA7lIsHCWL93zOOCza33OWylYIjYiJaXrjo8idCBkz
	 GkpjYu3vpWaS5XNMSKxZRrwUGhKfl+zqRyRaooewoS8GvAGg/BkL+IokYUHPkHP38BNqa
	 hzZhlHk2jUlSzSiZptOGOTXgFYgrfuP7owvNyTKdalTh5LLQotaukvsU4ohbQvQLg5KKt
	 yHwRnQnVUd5wS0pva3jj8lYPexylAZLSdBvIoqrUE2IxOIfhxPMxaormHztFT9lO/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xxX6ZM9ghrf9CFTPB68UxbmHoH0aZMbZDNuBRZiqjVc=;
	b=FzgXF3WzsgetPqZStehI3TXNCIqM7jXUHswX3TUcIUpW5l/vMyibURBixGgxVt6mzcEK
	 gLFMlXaKzMznwLeHwkBK/mwy7tzyrJZNuWobD5FjpMsU6NwHimHyYMLFiLwxnA2CnFnDd
	 kZWziHu5WyND1dg3ZVaFm6HeG8cHnsy08yUWq+G1Oy0ow2vVHExud3RmCkyXgTHBrUSMt
	 WZLKtGZGgJHjUx3U1tXJTA4gm3NPb6pV4E/sofm7cggdWJlNOT5k/jG5t25Gx19qNE57e
	 bCzoBo8SbWtEOfWdGagWYDc7jJCdTVGpaY67pogPX23AyUigFxUMeaIUsNMhybu15FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrlT1eAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466F7606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrlT1eAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BE71F000D9;
	Sat, 26 Dec 2026 05:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262789;
	bh=xxX6ZM9ghrf9CFTPB68UxbmHoH0aZMbZDNuBRZiqjVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrlT1eAc8dmobTKP/+lokU4UxdNDREIintMSNM6XWUHC3oPbU4koanrgvUoPcGJi/
	 PKyudX3RDuOcoxWi4/AXfB54dKUhi8ri4dR1CKYU9I80PMTibLriZAKj+KB3XU3ITX
	 cTs9q8YQ1bLBEe0SrCRXvp1y51Qun0uTQhPIcft6jTTlxFRZ7ZTkmIBchl8PRXmzEx
	 yuBGDd8A32qDSzYb1xK156jh0Bbotzcy2Bzuh2T9/nAOQRGENZJooe+5pDUU/6m8Uj
	 vKGITOINS960QlbGSpgwNH81nb/1sCoI2IE9noF7B+oBf4fXA4mfhr6v43NqcucPFO
	 B69i+4mWv6qCA==
Message-ID: <sashiko-outbox-288667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 06/10] net: Add
 SOF_TIMESTAMPING_BIND_CLOCKID socket option and TX support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-6-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-6-c90526c21bd4@intel.com>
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
Date: Sat, 26 Dec 2026 05:26:28 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] net: sock_set_timestamping() rejects valid
  TX/cmsg/SO_TIMESTAMP clock bindings
- [Medium] net: sock_set_timestamping() leaves stale sk_stamp across
  clock ID changes
- [Medium] net: sock_gettstamp() misclassifies valid CLOCK_AUX stamps
  with tv_sec =3D=3D 0
- [Medium] net: sk_clone() leaves half-bound state when
  swtstamp_get_clockid() fails
- [Medium] net: lockless sock_copy() in sk_clone() tears clock-binding
  state
- [Medium] net: missing memory ordering and reversed clockid/flag order
  in swtstamp
- [Medium] mptcp: mptcp_setsockopt_sol_socket_tstamp() drops
  sock_set_timestamp() error
- [Low] net: TX-only clock binding accepts CLOCK_AUX when
  CONFIG_POSIX_AUX_CLOCKS=3Dn
--

commit a1f2d1f466a7e3861807f4ed37f0d0f9316fd5f7
Author: Christopher S M Hall <christopher.s.hall@intel.com>

net: Add SOF_TIMESTAMPING_BIND_CLOCKID socket option and TX support

This commit introduces SOF_TIMESTAMPING_BIND_CLOCKID and struct
so_timestamping_clockid to bind a socket's software timestamps to
CLOCK_REALTIME or an auxiliary clock, wires up TX timestamping and
getsockopt/setsockopt handling, and manages clock ID references across
socket lifecycle transitions.

> diff --git a/net/core/sock.c b/net/core/sock.c
> index 8136b4921a857..da22af4d47420 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c

[ ... ]

> @@ -816,32 +818,58 @@ void sock_set_sndtimeo(struct sock *sk, s64 secs)
>  }
>  EXPORT_SYMBOL(sock_set_sndtimeo);
> =20
> -static void __sock_set_timestamps(struct sock *sk, bool val, bool new, b=
ool ns)
> +/*
> + * SO_TIMESTAMP[NS] and SIOCGSTAMP[NS] request receive timestamps, using
> + * the bound clock when SOF_TIMESTAMPING_BIND_CLOCKID is set.
> + */
> +static int sock_swtstamp_rx_get(struct sock *sk)
>  {
> +	int err;
> +
> +	if (!(sk->sk_tsflags & SOF_TIMESTAMPING_BIND_CLOCKID) ||
> +	    sock_flag(sk, SOCK_SWTSTAMP_RX))
> +		return 0;
> +
> +	err =3D swtstamp_add_clockid(sk->sk_swtstamp_clockid);
> +	if (!err)
> +		sock_set_flag(sk, SOCK_SWTSTAMP_RX);
> +
> +	return err;
> +}
> +
> +static int __sock_set_timestamps(struct sock *sk, bool val, bool new, bo=
ol ns)
> +{
> +	if (val) {
> +		int err =3D sock_swtstamp_rx_get(sk);
> +
> +		if (err)
> +			return err;
> +	}
> +
>  	sock_valbool_flag(sk, SOCK_RCVTSTAMP, val);
>  	sock_valbool_flag(sk, SOCK_RCVTSTAMPNS, val && ns);
> -	if (val)  {
> +	if (val) {
>  		sock_valbool_flag(sk, SOCK_TSTAMP_NEW, new);
>  		sock_enable_timestamp(sk, SOCK_TIMESTAMP);
>  	}
> +
> +	return 0;
>  }
> =20
> -void sock_set_timestamp(struct sock *sk, int optname, bool valbool)
> +int sock_set_timestamp(struct sock *sk, int optname, bool valbool)

[Severity: Medium]
Does mptcp_setsockopt_sol_socket_tstamp() in net/mptcp/sockopt.c drop
the error now returned by sock_set_timestamp()?

Now that sock_set_timestamp() can fail in sock_swtstamp_rx_get() before
setting SOCK_RCVTSTAMP or SOCK_TIMESTAMP,
mptcp_setsockopt_sol_socket_tstamp() still ignores its return value and
returns 0.  If a concurrent SO_TIMESTAMPING update runs between
sock_setsockopt() and lock_sock(sk) in
mptcp_setsockopt_sol_socket_tstamp(), a subflow can fail
swtstamp_add_clockid() and fall out of sync with the parent socket while
userspace sees success.  Capturing and returning the first error as
mptcp_setsockopt_sol_socket_timestamping() does would keep the callers
consistent.

[ ... ]

> @@ -895,6 +935,16 @@ int sock_set_timestamping(struct sock *sk, int optna=
me,
>  	    !(val & SOF_TIMESTAMPING_OPT_ID))
>  		return -EINVAL;
> =20
> +	if (val & SOF_TIMESTAMPING_BIND_CLOCKID) {
> +		if (!(val & (SOF_TIMESTAMPING_RX_SOFTWARE |
> +			     SOF_TIMESTAMPING_TX_SOFTWARE)) ||
> +		    !swtstamp_clockid_valid(clockid))
> +			return -EINVAL;
> +
> +		if (!sock_bind_clockid_capable(sk))
> +			return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Is requiring SOF_TIMESTAMPING_RX_SOFTWARE or SOF_TIMESTAMPING_TX_SOFTWARE
too restrictive for SOF_TIMESTAMPING_BIND_CLOCKID?

This rejects valid software timestamping configurations that the rest of
the patch supports, including TX_SCHED or TX_ACK without TX_SOFTWARE
(which __skb_tstamp_tx() already timestamps from the bound clock),
per-packet cmsg TX timestamping (where setsockopt() only sets
SOF_TIMESTAMPING_SOFTWARE), and sockets using only SO_TIMESTAMP[NS] or
SIOCGSTAMP[NS] (which rx_new below already accounts for via
sock_flag(sk, SOCK_TIMESTAMP)).

[ ... ]

> @@ -914,18 +964,38 @@ int sock_set_timestamping(struct sock *sk, int optn=
ame,
>  	    !(val & SOF_TIMESTAMPING_OPT_TSONLY))
>  		return -EINVAL;
> =20
> +	rx_new =3D val & SOF_TIMESTAMPING_BIND_CLOCKID &&
> +		 (val & SOF_TIMESTAMPING_RX_SOFTWARE ||
> +		  sock_flag(sk, SOCK_TIMESTAMP));
> +	if (rx_new && (!rx_old || clockid !=3D clockid_old)) {
> +		ret =3D swtstamp_add_clockid(clockid);
> +		if (ret)
> +			return ret;
> +		added =3D true;
> +	}

[Severity: Low]
Can TX-only clock binding succeed for CLOCK_AUX0..7 when
CONFIG_POSIX_AUX_CLOCKS is disabled?

When rx_new is false, swtstamp_add_clockid() is skipped and clockid is
only checked with swtstamp_clockid_valid(), which accepts
CLOCK_AUX..CLOCK_AUX_LAST unconditionally in swtstamp_find_slot().  With
CONFIG_POSIX_AUX_CLOCKS=3Dn, ktime_get_aux() is a stub returning false, so
setsockopt() returns 0 and __skb_tstamp_tx() silently drops every TX
software timestamp.

>  	if (val & SOF_TIMESTAMPING_BIND_PHC) {
>  		ret =3D sock_timestamping_bind_phc(sk, timestamping.bind_phc);
> -		if (ret)
> +		if (ret) {
> +			if (added)
> +				swtstamp_del_clockid(clockid);
>  			return ret;
> +		}
>  	}
> =20
> +	if (val & SOF_TIMESTAMPING_BIND_CLOCKID)
> +		WRITE_ONCE(sk->sk_swtstamp_clockid, clockid);
>  	WRITE_ONCE(sk->sk_tsflags, val);
> +	sock_valbool_flag(sk, SOCK_SWTSTAMP_RX, rx_new);
>  	sock_valbool_flag(sk, SOCK_TSTAMP_NEW, optname =3D=3D SO_TIMESTAMPING_N=
EW);
>  	sock_valbool_flag(sk, SOCK_TIMESTAMPING_ANY, !!(val & TSFLAGS_ANY));

[Severity: Medium]
Should sock_set_timestamping() reset sk->sk_stamp to SK_DEFAULT_STAMP
when the effective clock changes?

If a socket with SOCK_TIMESTAMP received a packet while unbound or bound
to a different clock, sk->sk_stamp still holds that earlier timestamp.
A later SIOCGSTAMP[NS] call in sock_gettstamp() returns that cached
timestamp from the previous clock instead of -ENOENT, breaking the
invariant that bound sockets never report timestamps from another clock.

[Severity: Medium]
Are sk_swtstamp_clockid, sk_tsflags, and SOCK_SWTSTAMP_RX ordered
against lockless readers?

sock_set_timestamping() updates sk_swtstamp_clockid, sk_tsflags, and
SOCK_SWTSTAMP_RX with plain WRITE_ONCE() and sock_valbool_flag(), while
lockless readers such as __skb_tstamp_tx(), sock_gettstamp(),
__sock_recv_timestamp(), and sk_getsockopt() read sk_tsflags and then
sk_swtstamp_clockid with plain READ_ONCE().  On weakly ordered
architectures, a reader can see SOF_TIMESTAMPING_BIND_CLOCKID set with
the initial sk_swtstamp_clockid of 0 (CLOCK_REALTIME).

Even on TSO architectures, swtstamp_skb_time() reads
sk_swtstamp_clockid before checking sk_rx_clockid_bound(sk), and an
RX-to-TX rebind overwrites sk_swtstamp_clockid before clearing
SOCK_SWTSTAMP_RX:

CPU0                              CPU1 (<softirq>)
sock_set_timestamping()
  WRITE_ONCE(sk_swtstamp_clockid,
             CLOCK_AUX1)
                                  swtstamp_skb_time()
                                    clockid =3D READ_ONCE(
                                        sk_swtstamp_clockid)
                                    sk_rx_clockid_bound(sk) =3D=3D true
                                      <-- converts with TX-only CLOCK_AUX1
  sock_valbool_flag(sk,
                    SOCK_SWTSTAMP_RX,
                    false)

In the opposite direction (TX-only CLOCK_AUX0 to RX-bound CLOCK_AUX1),
swtstamp_skb_time() can load CLOCK_AUX0 before sock_set_timestamping()
runs and then observe SOCK_SWTSTAMP_RX set, converting the packet with
the old clock.

[ ... ]

> @@ -2595,6 +2695,10 @@ struct sock *sk_clone(const struct sock *sk, const=
 gfp_t priority,
>  	if (sock_wants_netstamp(newsk))
>  		net_enable_timestamp();
> =20
> +	if (sk_rx_clockid_bound(newsk) &&
> +	    !swtstamp_get_clockid(newsk->sk_swtstamp_clockid))
> +		sock_reset_flag(newsk, SOCK_SWTSTAMP_RX);

[Severity: Medium]
Does clearing only SOCK_SWTSTAMP_RX here leave newsk in a half-bound
state when swtstamp_get_clockid() fails?

If the listener unbinds or closes and drops the last reference to the
clock ID before swtstamp_get_clockid() runs, newsk keeps
SOF_TIMESTAMPING_BIND_CLOCKID, SOF_TIMESTAMPING_RX_SOFTWARE,
SOCK_TIMESTAMP, and SOCK_RCVTSTAMP while SOCK_SWTSTAMP_RX is cleared.
getsockopt(SO_TIMESTAMPING) still reports RX binding active, but
_swtstamp_resolve() zeroes skb->tstamp and wipes skb->swtstamp on every
packet, breaking SO_TIMESTAMPING RX timestamps, forcing SO_TIMESTAMP[NS]
to synthesize recvmsg-time stamps, and preventing sock_gettstamp() from
re-acquiring the clock ID because SOCK_TIMESTAMP is already set.

[Severity: Medium]
Can lockless sock_copy() in sk_clone() tear clock-binding state against
a concurrent sock_set_timestamping() on the listening socket?

sock_copy() copies sk_flags (before sk_dontcopy_begin) and
sk_swtstamp_clockid/sk_tsflags (after sk_dontcopy_end) in two separate
memcpy calls without holding lock_sock(sk):

CPU0                              CPU1 (<softirq>)
sock_set_timestamping(sk)         sk_clone(sk)
  /* unbinding BIND_CLOCKID */      sock_copy():
                                      memcpy(sk_flags) /* RX=3D1 */
  WRITE_ONCE(sk_tsflags, 0)
                                      memcpy(sk_tsflags) /* BIND=3D0 */
  sock_valbool_flag(sk,
                    SOCK_SWTSTAMP_RX,
                    false)
                                    swtstamp_get_clockid(...) =3D=3D true
                                      <-- unbound child pins slot

This pins the clock ID slot for the lifetime of the unbound child socket
and makes sock_skb_stamp() return SK_DEFAULT_STAMP (-ENOENT) when
!skb->tstamp && skb->swtstamp.cs_id.  The reverse interleaving while
binding leaves newsk with BIND_CLOCKID|RX_SOFTWARE set and
SOCK_SWTSTAMP_RX clear, permanently breaking RX timestamps.

[ ... ]

> @@ -4022,20 +4126,31 @@ int sock_gettstamp(struct socket *sock, void __us=
er *userstamp,

[ ... ]

>  	ts =3D ktime_to_timespec64(sock_read_timestamp(sk));
>  	if (ts.tv_sec =3D=3D -1)
>  		return -ENOENT;
>  	if (ts.tv_sec =3D=3D 0) {
> -		ktime_t kt =3D ktime_get_real();
> +		ktime_t kt;
> +
> +		if (!(READ_ONCE(sk->sk_tsflags) & SOF_TIMESTAMPING_BIND_CLOCKID))
> +			kt =3D ktime_get_real();
> +		else if (!swtstamp_clock_now(READ_ONCE(sk->sk_swtstamp_clockid),
> +					     &kt))
> +			return -ENOENT;
>  		sock_write_timestamp(sk, kt);
>  		ts =3D ktime_to_timespec64(kt);
>  	}

[Severity: Medium]
Does checking ts.tv_sec =3D=3D 0 misclassify valid CLOCK_AUX timestamps in
the first second after epoch 0?

aux_clock_enable() zero-initializes newly enabled auxiliary clocks, so
packets received while 0 < sk_stamp < NSEC_PER_SEC have ts.tv_sec =3D=3D 0
with non-zero ts.tv_nsec.  sock_gettstamp() treats them as unset and
overwrites sk->sk_stamp with the current clock time (or returns -ENOENT
if the clock was disabled).  Checking the raw ktime_t against 0 (or
checking both tv_sec and tv_nsec) avoids corrupting valid [0, 1s)
auxiliary timestamps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D6
