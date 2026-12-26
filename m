Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262791;
	b=PgT4NX4NRnyf01kcYVbjYThxv0gAnTKy4YNxxP/9S4bmJXy3y0ehK+nme/w9TvZXb99z
	 I/WOFFvopbu+mvIG0kH6Yo494PzEzpno4oVxkqX+UiCVeIloN5ebxQLHHy4JIGd0Tcbn3
	 zZn/sLSlZAiJbrE619L9tlzbzuqC2uyKmtYfgPmJdd5JqD+cGpRMpfTjLHFgudDHGRYL2
	 tn2znfY+hUezZ5i6pA8+JHxy8Tz9TMZhGxDzlmA0CC4Z9dFZslg60mHzC8NvuHcY9ymUN
	 1GCTZSfEoaHX/MXulEjRU55IawlU4OSOpFSdlo5vhfQOl/MzY68C8dPrvwvAfeG+uIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bvyVAacVzPgzYcut2KfPOEI60O+JYfIGYRI0ciMXITY=;
	b=4ReT9pYvprvTNLfocQflFmtqTg3nEoyCQUTlSIKa00WqXUVloP3eCpBSMUkgm7lC17NC
	 HafAM9z+X45COdNj8C5SV3me5OuTQ2C8oOUxRiiQYnHNsRT+UNXC4v0xczMicvWgdlb1b
	 oABFIwVH9wfGW9fzU34XQt5ZiABTElPu642TMBw4VoaTK+fwOmoQVfFW/pm4XZkyOvkW7
	 4Sh43Ji9r4nS1u2RhXL3DOrrgmxP4WQcDmdXjn5rt/cL19Fga+R7TJcVOkytKtJbKGw57
	 59eujsD8P3T8Psg7Pq53wR5FQ0cuPfLJxs2x1a65C0HjrFTU9/Ph7NpkO3CMbbgb2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcdyajHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BB7606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcdyajHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A625E1F000D9;
	Sat, 26 Dec 2026 05:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262790;
	bh=bvyVAacVzPgzYcut2KfPOEI60O+JYfIGYRI0ciMXITY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BcdyajHbyQRk8S7DwIYx81dg5NY4ijOUf5V3ZSYyyvDSnDmIriHrQbuNAQ1Nno9oX
	 ChxveP3Fvo/fHW9v8AB9QJIMpcgDffIJKPd4ptaMKxFogn7Xjhj/4wk+EUFHSLR0eC
	 WC08Kd8fAoHDDb1JysvMY9J+MPe7xq7Jj3kIAWmHgQ5gOe1cnNx2xvXcmrx66j/0D9
	 TwNCSckaZrd10Fs/3hwLgxucN/tAI/q/AbnGrz99zlBcuWwvUaoKcW74KpRmueeI1H
	 v27ytnGpjfvMFG8CSSndVk2BKyhp+0Y3TNiT1XyagazFygzoZkesn4vFTdNPVg4MRo
	 tuo0Z6Kc7DukQ==
Message-ID: <sashiko-outbox-288670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 09/10] docs: net: Document
 SOF_TIMESTAMPING_BIND_CLOCKID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-9-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-9-c90526c21bd4@intel.com>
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
Date: Sat, 26 Dec 2026 05:26:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mptcp: sync_socket_options() omits
  SOF_TIMESTAMPING_BIND_CLOCKID sync
- [Medium] net: swtstamp_add_clockid() fast path skips ENODEV/EOPNOTSUPP
  validation
- [Low] docs: net: timestamping.rst uses non-existent
  CLOCK_AUX0..CLOCK_AUX7 macros
- [Low] docs: net: timestamping.rst overstates ENODEV/EOPNOTSUPP on
  TX-only binds
--

commit 06979675827c4cea65fa56428a8ea6d17f9aa7db
Author: Christopher S M Hall <christopher.s.hall@intel.com>

docs: net: Document SOF_TIMESTAMPING_BIND_CLOCKID

This commit documents SOF_TIMESTAMPING_BIND_CLOCKID and struct
so_timestamping_clockid in Documentation/networking/timestamping.rst,
along with bound-clock behavior for PACKET_MMAP rings in
Documentation/networking/packet_mmap.rst.

> diff --git a/Documentation/networking/timestamping.rst b/Documentation/ne=
tworking/timestamping.rst
> index 2162c4f2b28a6..73d265082e4a1 100644
> --- a/Documentation/networking/timestamping.rst
> +++ b/Documentation/networking/timestamping.rst
> @@ -306,6 +306,46 @@ SOF_TIMESTAMPING_OPT_RX_FILTER:
>    dependent on other sockets. This flag isolates the socket for more
>    deterministic behavior.
> =20
> +SOF_TIMESTAMPING_BIND_CLOCKID:
> +  Report the software timestamps of the socket in the clock selected by
> +  the bind_clockid field instead of CLOCK_REALTIME. The clock is
> +  CLOCK_REALTIME or one of CLOCK_AUX0 to CLOCK_AUX7. The flag requires
> +  SOF_TIMESTAMPING_RX_SOFTWARE or SOF_TIMESTAMPING_TX_SOFTWARE and the
> +  option has to be passed as a full struct so_timestamping_clockid::
> +
> +    struct so_timestamping_clockid tsc =3D {
> +            .flags =3D SOF_TIMESTAMPING_RX_SOFTWARE |
> +                     SOF_TIMESTAMPING_TX_SOFTWARE |
> +                     SOF_TIMESTAMPING_SOFTWARE |
> +                     SOF_TIMESTAMPING_BIND_CLOCKID,
> +            .bind_clockid =3D CLOCK_AUX0,
> +    };
> +    err =3D setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &tsc, sizeof(tsc=
));

[Severity: Low]
Should this reference CLOCK_AUX through CLOCK_AUX_LAST instead of
CLOCK_AUX0 and CLOCK_AUX7?

include/uapi/linux/time.h only defines CLOCK_AUX, MAX_AUX_CLOCKS, and
CLOCK_AUX_LAST, so the example assigning .bind_clockid =3D CLOCK_AUX0 will
not compile against the UAPI headers.

> +
> +  The call fails with EINVAL if the clock is neither CLOCK_REALTIME nor
> +  an AUX clock, with ENODEV if the AUX clock is not valid and with
> +  EOPNOTSUPP if the current clocksource cannot be converted or the
> +  socket is not a TCP, UDP, MPTCP or raw socket over AF_INET or
> +  AF_INET6, or an AF_PACKET socket.

[Severity: Low]
Does a TX-only bind actually fail with ENODEV or clocksource EOPNOTSUPP?

In net/core/sock.c, sock_set_timestamping() skips swtstamp_add_clockid()
unless SOF_TIMESTAMPING_RX_SOFTWARE or SOCK_TIMESTAMP is set.  Because
swtstamp_snapshot() is the only path returning -ENODEV or -EOPNOTSUPP
for CSID_GENERIC, a TX-only bind returns 0 in both cases.

Should this clarify that those errors only apply when receive timestamp
conversion is enabled, or should sock_set_timestamping() validate the
AUX clock on TX-only binds?

> +
> +  Receive timestamps are the clocksource counter captured when the
> +  packet entered the kernel, converted into the bound clock when the
> +  packet is queued to the socket. Transmit timestamps are read from the
> +  bound clock when they are generated. A timestamp that was taken but
> +  cannot be converted, for example because the clock became invalid or
> +  the system clocksource changed in between, is not reported. Where the
> +  stack fills in a missing timestamp of an unbound socket with the
> +  current CLOCK_REALTIME (SO_TIMESTAMP[NS], SIOCGSTAMP[NS] and the
> +  PF_PACKET RX_RING), a bound socket gets the current time of the bound
> +  clock instead. The stack never falls back to another clock.

[Severity: High]
Can an MPTCP socket bound to an AUX clock silently drop receive
timestamps or receive CLOCK_REALTIME timestamps instead?

In net/mptcp/sockopt.c (added in commit "inet: Support
SOF_TIMESTAMPING_BIND_CLOCKID on TCP, UDP, MPTCP, and RAW"),
mptcp_setsockopt_sol_socket_timestamping() only configures subflows
already in msk->conn_list.

sync_socket_options() never copies sk_tsflags, sk_swtstamp_clockid,
SOCK_SWTSTAMP_RX, or SOCK_TIMESTAMP onto new or joined subflows.  When
setsockopt(SO_TIMESTAMPING) precedes bind(), listen(), or connect(),
the initial subflow is created lazily without the bound clock.

Packets on an unconfigured subflow skip swtstamp_resolve() in
tcp_v4_rcv() and tcp_v6_rcv().  If another socket enabled
netstamp_needed_key, mptcp_init_skb() forwards CLOCK_REALTIME timestamps
to the AUX-bound socket; otherwise receive timestamps are dropped.

> +
> +  Like SOF_TIMESTAMPING_RX_SOFTWARE, SO_TIMESTAMP[NS] and SIOCGSTAMP[NS]
> +  request receive timestamps of a bound socket in the bound clock. They
> +  fail with ENODEV or EOPNOTSUPP under the same conditions as the bind.

[Severity: Medium]
Does swtstamp_add_clockid() still return -ENODEV or -EOPNOTSUPP if
another socket already holds a reference to that clock slot?

In net/core/dev.c (added in commit "net: Add clock registry and counter
conversion for software timestamps"), swtstamp_add_clockid() returns 0
on the fast path whenever atomic_inc_not_zero(&slot->users) succeeds,
skipping swtstamp_snapshot().

If the AUX clock is disabled or the clocksource switches to CSID_GENERIC
while an RX-bound socket is open, another socket binding that clock or
enabling SO_TIMESTAMP[NS] / SIOCGSTAMP[NS] via sock_swtstamp_rx_get()
gets 0 instead of an error and silently receives no timestamps.

Similarly, repeating setsockopt(SO_TIMESTAMPING) on an already RX-bound
socket with the same clockid skips swtstamp_add_clockid() in
sock_set_timestamping() and returns 0 even if the clock or clocksource
is no longer valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D9
