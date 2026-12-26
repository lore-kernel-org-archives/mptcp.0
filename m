Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262791;
	b=uZuYyxRXyy0/kdvOppTYV/b8XdSpmhpptAtdfbwyoLXMnjoSM+Kf0CxQnxZT884VJDbK
	 t3pCyxWcGpug3OE81zNyoIfNfNlmWPnfRWPTOQR8BMIHtssFqCXEyrz8SdotmrPiCU9y7
	 GGFRCGdEX8XvR79VNYvUKmBVUjlquyNeLRQ8mDkXmq9xdjGnF+wC0lgSwKfQOpypSbI6m
	 klXmwFcUiC94klnA2eB1ciZ6aLUhk6jIYiUSCM1p+3rqvfl31oZ1wNqhGTeAKqqxAef4I
	 474AMyrRIMm04nCbS62Kcthw73xQ2ulPj5zjjWJEEMyzhrYrvzNfH9kwMTgoC9bfqUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IYvXk9sADfejKqS8F2ZJF5MRIqY+vxsWbzZQFSUHzsQ=;
	b=IxgnWiSBH12Uu4fVwrUzmxPo2mOcv0X1/PAqoRU68xoL9h+dM7Ooy159vYJgdwmz1y83
	 qaE9g/cZ4Wv7s1Thtk0bIQh4cCDIJXO42jJUx/lbRsjPFW6jX62cZCxR/563Okjix9Sgj
	 kMoi5WuGWDPNHOEI0ka4j9uh5EYbUu3ko6rAvKYpn9aEFNOhSEF24xj1xpqs3TIUAjET5
	 NJ/a50mLP71cv7pfSXzs46QvxKVZJ5Q+6qPWgfDJ9Jg+GLeblTxFhlMifoXd+iox9K3w6
	 c4kyy5b9KQl4+hQvt1mIlEHSEL1X/ybId86OJpEI48ZfeY6ixgOmEk0Z6ts0dw19U1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE9FfyHk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E8D606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE9FfyHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C96F1F000D9;
	Sat, 26 Dec 2026 05:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262791;
	bh=IYvXk9sADfejKqS8F2ZJF5MRIqY+vxsWbzZQFSUHzsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PE9FfyHk6SBm7C+iqKsmrdbiHUcxBtdNGhK4pfJkmhK1kzyJfLTeHQ9kJINUh8fKG
	 tSM1QJo/mL7cKTw0a5659s+1Wp5YdHNmK14wpPiLOzS+yAlDPGL8AlyBjdC2DMT/lE
	 yEac64O8gXV2HL5DEv7V3zJ3Oo932/aSOTbRmLXLDFe4geZ3BBNsdtGI6SsivpHiKw
	 1J8yB/A47oA16Q6O8sOIrV6XzF2BIqCmO5305DpTOc/v14FjxasVD1oPs5RlC7SvaS
	 lHpq/zyQiWvCUeSP33i1+Bg3ikbriS2yu0d9GOLOWYbFFjtw/d9CmCRB5xzVUY52ga
	 hIkHdBWefFUAg==
Message-ID: <sashiko-outbox-288671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 10/10] selftests: net: Add
 SOF_TIMESTAMPING_BIND_CLOCKID tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-10-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-10-c90526c21bd4@intel.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests: net: SKIP() masks EXPECT_EQ() failures in api
  aux_not_valid
- [Medium] selftests: net: unaligned msg_control and CMSG_DATA casts in
  recv_msg()
- [Low] selftests: net: silent PASS return for CLK_LEGACY in packet
  tx_ring_v2
- [Low] selftests: net: cross-block timestamp state leak in packet
  rx_ring_v3
- [Low] selftests: net: oversized optlen stack OOB read in api
  short_optlen
- [Low] selftests: net: missing AF_PACKET ring munmap() and close() in
  packet tests
--

commit 41376b211109e4a4362035baf27e286826da7d0e
Author: Christopher S M Hall <christopher.s.hall@intel.com>

selftests: net: Add SOF_TIMESTAMPING_BIND_CLOCKID tests

This commit adds a new kselftest suite covering SOF_TIMESTAMPING_BIND_CLOCK=
ID
across socket option API checks, UDP/TCP/MPTCP receive and transmit software
timestamps, and AF_PACKET sockets and rings.

> diff --git a/tools/testing/selftests/net/so_timestamping_bind_clockid.c b=
/tools/testing/selftests/net/so_timestamping_bind_clockid.c
> new file mode 100644
> index 0000000000000..6b55e945349e0
> --- /dev/null
> +++ b/tools/testing/selftests/net/so_timestamping_bind_clockid.c

[ ... ]

> +static int recv_msg(struct __test_metadata *_metadata, int fd, int flags,
> +		    int wait_ms, struct rx *r)
> +{
> +	char buf[512], ctrl[512];

[ ... ]

> +	for (cm =3D CMSG_FIRSTHDR(&msg); cm; cm =3D CMSG_NXTHDR(&msg, cm)) {
> +		if (cm->cmsg_level =3D=3D SOL_SOCKET && cm->cmsg_type =3D=3D SO_TIMEST=
AMPING_NEW) {
> +			const struct scm_timestamping64 *tss =3D (void *)CMSG_DATA(cm);
> +
> +			if (tss->ts[0].tv_sec || tss->ts[0].tv_nsec) {
> +				r->has_ts =3D true;
> +				r->ts =3D ts_ns(&tss->ts[0]);
> +			}
> +		} else if (cm->cmsg_level =3D=3D SOL_SOCKET && cm->cmsg_type =3D=3D SO=
_TIMESTAMPNS_NEW) {
> +			r->has_tsns =3D true;
> +			r->tsns =3D ts_ns((const struct __kernel_timespec *)CMSG_DATA(cm));
> +		} else if ((cm->cmsg_level =3D=3D SOL_IP && cm->cmsg_type =3D=3D IP_RE=
CVERR) ||
> +			   (cm->cmsg_level =3D=3D SOL_IPV6 && cm->cmsg_type =3D=3D IPV6_RECVE=
RR)) {
> +			const struct sock_extended_err *ee =3D (void *)CMSG_DATA(cm);

[Severity: Medium]
Can these direct casts of CMSG_DATA(cm) cause unaligned accesses and SIGBUS
on strict-alignment 32-bit architectures?

ctrl is a plain char array with 1-byte alignment rather than being aligned
to struct cmsghdr.  Even with a properly aligned buffer, sizeof(struct
cmsghdr) is 12 bytes on 32-bit targets, leaving CMSG_DATA(cm) only 4-byte
aligned for the 8-byte fields in struct scm_timestamping64 and struct
__kernel_timespec.

Aligning ctrl via a union with struct cmsghdr and copying the cmsg payloads
into local structs with memcpy() avoids this.

[ ... ]

> +TEST_F(api, short_optlen)
> +{
> +	struct so_timestamping_clockid so =3D {
> +		.flags =3D SOF_RX | SOF_TIMESTAMPING_BIND_CLOCKID,
> +		.bind_clockid =3D CLOCK_REALTIME,
> +	};

[ ... ]

> +	EXPECT_EQ(setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING_NEW, &so, sizeof(s=
o) + 4), -1);
> +	EXPECT_EQ(errno, EINVAL);

[Severity: Low]
Does passing sizeof(so) + 4 with &so read 4 bytes past the end of the stack
variable?

When a CGROUP_SETSOCKOPT BPF program is attached,
__cgroup_bpf_run_filter_setsockopt() copies optlen bytes from optval before
sk_setsockopt() runs, reading 4 adjacent bytes off the stack (and tripping
AddressSanitizer/Valgrind).  Passing a larger stack buffer containing so
followed by an extra int would avoid the out-of-bounds length.

[ ... ]

> +	/* the clock was never enabled: it has no time to convert to */
> +	EXPECT_EQ(set_bound(fd, SOF_RX, CLOCK_AUX + idx), -ENODEV);
> +
> +	/* transmit timestamps alone convert nothing, SO_TIMESTAMPNS asks to */
> +	EXPECT_EQ(set_bound(fd, SOF_TX, CLOCK_AUX + idx), 0);
> +	EXPECT_EQ(set_tsns(fd, NULL), -ENODEV);
> +	close(fd);
> +	fd =3D socket(AF_INET, SOCK_DGRAM, 0);
> +	ASSERT_GE(fd, 0);
> +	ret =3D clk_acquire(&self->aux, CLK_AUX);
> +	if (ret)
> +		SKIP(return, "%s", clk_skip_reason(ret));

[Severity: Medium]
Can this SKIP() overwrite a KSFT_FAIL recorded by the preceding EXPECT_EQ()
checks?

aux_clock_enable is world-readable while writing requires CAP_SYS_TIME, so
an unprivileged run (such as under unshare -Urn) passes aux_find_free(),
runs the three EXPECT_EQ() checks, and then fails clk_acquire().

Because SKIP() unconditionally sets _metadata->exit_code =3D KSFT_SKIP, any
failure in the initial checks is silently reported as a skip (and fd is left
open on return).  Using ASSERT_EQ() for the initial checks or splitting the
never-enabled and disabled-after-enable cases avoids masking failures.

[ ... ]

> +	r->map =3D mmap(NULL, (size_t)r->block_size * r->block_nr, PROT_READ | =
PROT_WRITE,
> +		      MAP_SHARED, fd, 0);
> +	ASSERT_NE(r->map, MAP_FAILED);
> +}

[Severity: Low]
Should this mmap() have a matching munmap() before closing the socket in
ring_v2_check(), rx_ring_v3, and tx_ring_v2?

Because the MAP_SHARED VMA holds a reference to the socket file, close(fd)
alone does not run packet_release(), leaving the socket and its TPACKET_V3
timer active across FIXTURE_TEARDOWN(packet).  tx_ring_v2 also omits
close(fd) on both its early return and normal exit.

[ ... ]

> +TEST_F(packet, rx_ring_v3)
> +{
> +	int64_t ring_created, after, first_pkt_ts =3D 0, last_pkt_ts =3D 0;
> +	int fd, ret, got =3D 0, tries, i, n;
> +	struct ring r;

[ ... ]

> +	for (tries =3D 0; tries < 2000 && !got; tries++) {
> +		for (i =3D 0; i < r.block_nr; i++) {
> +			struct tpacket_block_desc *bd =3D (void *)(r.map + (size_t)i * r.bloc=
k_size);

[ ... ]

> +			if (got) {
> +				/* opened with the ring, before the first packet */
> +				check_ts(_metadata, &self->clk, bd_first, ring_created, after);
> +				EXPECT_LE(bd_first, first_pkt_ts + TS_SLACK_NS);
> +				check_ts(_metadata, &self->clk, bd_last, ring_created, after);
> +				EXPECT_GE(bd_last, last_pkt_ts - TS_SLACK_NS);
> +			}

[Severity: Low]
Can stale got, first_pkt_ts, and last_pkt_ts values leak across blocks in
the inner loop and trigger spurious failures?

Because the inner loop never resets per-block state or breaks, a second
ready block in the same pass still enters if (got).  When the 20 ms
tp_retire_blk_tov timer opens block j with a newer ts_first_pkt, comparing
it to block i's first_pkt_ts fails the 5 ms TS_SLACK_NS check.

Tracking match state per block or breaking once a matching block is checked
prevents cross-block contamination.

[ ... ]

> +	if (variant->mode =3D=3D CLK_LEGACY)
> +		return;
> +
> +	EXPECT_TRUE(h->tp_status & TP_STATUS_TS_SOFTWARE) {
> +		TH_LOG("frame status %#x", h->tp_status);
> +	}
> +	ts =3D (int64_t)h->tp_sec * NSEC_PER_SEC + h->tp_nsec;
> +	check_ts(_metadata, &self->clk, ts, before, after);
> +}

[Severity: Low]
Should the CLK_LEGACY branch call SKIP(return, ...) with a reason instead
of a bare return?

The bare return bypasses the timestamp checks and silently reports a pass
for packet.legacy.tx_ring_v2, contradicting both the file header comment
stating CLK_LEGACY runs the same checks and the explicit SKIP() calls used
for non-applicable variants elsewhere in this test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D10
