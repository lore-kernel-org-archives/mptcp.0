Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102156;
	b=wBpmsf62ECi3WRPAW3QP/9rDtJPIJluHJpPDq9/WlJE44ruKW8qKvPPD8P1D6p/F5PBg
	 PXZvP+tHhd4qSO0pLQML0agJO8wgTW+yKF90vLizUKiELrsciapRDUjdObQ/keSBkaeou
	 XvI7xusWXD2TSS6xDn/a5OdUvZshYU6xFPRY4V8nKK8/XEeX/vaPHx1PjJVf9Lg1NI3L7
	 W+Bh/9NPI8mlU+1HgvPyMKoZ3KJzlzJsaYyLfzqpHgep5X7+FRwDWbtlt4g0Gde0WA2tz
	 r+mtWwr/WCVbgXXZvq1RXP9Eh40AfLTXkmsN7xxVywOw+ZxeT/XXlpDq0C7W30Te6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y4vsFWLeYD6Bv1btRh8ht3whpkgMz6FnDxhu6zCCbTA=;
	b=Z2N27WLOk7yDoP7ey3uw61XA0Xch6X7DKejmXt1ZsAdHshwnvYclYNdzmnmhNgdTNp4F
	 wSpVdKl4c1v452f5M2hpBeVlvAUVFuuOUyAP09WacyO3NqGWp3dLDvvNU/jEwkegjiUux
	 7CtvXpDitHHNNicr7Raq0IycmVw7laqG1w3cLliVpR53AVkIrhH/S6TVqCIk9kcvX5ZPq
	 Z7pGcID1A0s+xVuqAh//kBAyv22EKnKv6U7CqRaq5e96cSmBkYV3O+SuZiT8aoe983j9N
	 VTFEQ2wPweYbpZ1VXYQde3EZeF0I3Xq3yLaXJdurjuyqxBBXztA1q9ARfHADKuhn+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZaPW4ld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE79D606A320
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZaPW4ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5415A1F000D9;
	Thu, 24 Dec 2026 08:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102156;
	bh=y4vsFWLeYD6Bv1btRh8ht3whpkgMz6FnDxhu6zCCbTA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jZaPW4ldMotgsqcwK3RWSIHk/FxJuxH6TQw/M0GiqoCKJbd6DQDc3NbqQKP8fvaIG
	 s4CCDfQMoD/CqVJs5Ra2wkvN1mFIdAqATqJcdOJVfUO/ZzE8sh8gDct0J2WwZSyJSG
	 10ATukIJLUDx9/TVvEbLyG3lXKPqRg+aFAxxRGyajOdJvsyBGHX6HeySWWbMx3iZQS
	 isXfrmRFil8YS4IWpaOx1GzGWxQ/eUppmDdcrQR5GPD1ELSikpjmgHHwhzjKwGy8dd
	 Y7Wf+O5VXOuxqXqlEd4iuNQbo3P/4QL1TiW3ySn+f+aXCK+pInfWZjvXqoofDLiiUX
	 jE1V8cBtrxLhw==
Message-ID: <sashiko-outbox-287076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v10 2/2] selftests: mptcp: bpf: exercise the
 subflow avoid flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20261224083732.3480622-3-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
 <20261224083732.3480622-3-kalpan.jani@mpiricsoftware.com>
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
Date: Thu, 24 Dec 2026 08:49:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/bpf: direct UAPI mptcp.h include breaks build
  without mptcp_pm.h
- [Medium] selftests/bpf: send_recv_server() samples MPTCP_FULL_INFO
  before client recv()
- [Low] selftests/bpf: deprecated CHECK() macro retained in
  send_data_and_verify()
--

commit a758f01059a799d599a0a59e443eb0986ecdc3a6
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

selftests: mptcp: bpf: exercise the subflow avoid flag

This commit adds a BPF scheduler selftest for subflow avoidance and
switches MPTCP scheduler path verification to query MPTCP_FULL_INFO
statistics inside send_recv_data_with_mptcp_stats().

> diff --git a/tools/testing/selftests/bpf/network_helpers.c b/tools/testin=
g/selftests/bpf/network_helpers.c
> index 70c6e4271ca1e..2a80f2a4249b5 100644
> --- a/tools/testing/selftests/bpf/network_helpers.c
> +++ b/tools/testing/selftests/bpf/network_helpers.c

[ ... ]

> @@ -22,8 +25,12 @@
> =20
>  #include <linux/ip.h>
>  #include <netinet/udp.h>
> -#include <netinet/tcp.h>
>  #include <net/if.h>
> +#include "../../../../include/uapi/linux/mptcp.h"

[Severity: Medium]
Does including ../../../../include/uapi/linux/mptcp.h directly break the
build on hosts whose /usr/include/linux headers predate Linux 6.7?

include/uapi/linux/mptcp.h unconditionally includes <linux/mptcp_pm.h>,
which is not in tools/include/uapi/linux/, and BPF selftest userspace
CFLAGS in tools/testing/selftests/bpf/Makefile.buildvars do not add
include/uapi to the search path.  Compiling network_helpers.c then fails
with a missing linux/mptcp_pm.h error, breaking test_progs and other BPF
selftest binaries.

Consider syncing the needed headers into tools/include/uapi/linux/ or
defining the minimal MPTCP_FULL_INFO ABI types locally with #ifndef
guards.

[ ... ]

> @@ -691,22 +753,92 @@ static void *send_recv_server(void *arg)
>  	}
> =20
>  done:
> -	if (fd >=3D 0)
> +	if (fd >=3D 0) {
> +		if (a->stats && !err) {
> +			struct mptcp_full_info mfi =3D {};
> +			struct mptcp_subflow_info sfinfo[MAX_MPTCP_TEST_SUBFLOWS] =3D {};
> +			struct mptcp_tcp_info tcp_info[MAX_MPTCP_TEST_SUBFLOWS] =3D {};

[ ... ]

> +			if (getsockopt(fd, SOL_MPTCP, MPTCP_FULL_INFO,
> +				       &mfi, &optlen)) {
> +				int saved_errno =3D errno;
> +
> +				err =3D -saved_errno;

[ ... ]

> +		close(fd);
> +	}
> +
>  	if (err) {
>  		WRITE_ONCE(a->stop, 1);
>  		return ERR_PTR(err);
>  	}

[Severity: Medium]
Can send_recv_server() sample MPTCP_FULL_INFO before the client thread in
__send_recv_data() finishes receiving all bytes?

__send_recv_data()                send_recv_server()
  recv(...)                         send() queues final bytes
                                    getsockopt(..., MPTCP_FULL_INFO, ...)
                                      <-- misses queued bytes
                                    close(fd)
  recv() drains remaining bytes

send() returning only guarantees that total_bytes were copied into the
kernel send queue, not transmitted onto TCP subflows or received by the
peer.  Late sends onto an avoided or backup subflow while the client
drains recv() will be missing from tcpi_bytes_sent (allowing WITHOUT_DATA
checks to pass silently), and if MP_JOIN has not completed yet,
num_subflows can still be below 2 and fail send_data_and_verify().

Also, if getsockopt(MPTCP_FULL_INFO) fails while __send_recv_data() is
still draining data, setting a->stop aborts the recv() loop with -EINTR,
which masks the server thread's error in __send_recv_data().

Waiting for the receiver thread to finish draining total_bytes (or exit
on error) before querying MPTCP_FULL_INFO and closing fd would avoid both
races.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/mptcp.c b/tools/testi=
ng/selftests/bpf/prog_tests/mptcp.c
> index d77c9f8c53c75..b0ce54486b54f 100644
> --- a/tools/testing/selftests/bpf/prog_tests/mptcp.c
> +++ b/tools/testing/selftests/bpf/prog_tests/mptcp.c

[ ... ]

> @@ -686,14 +706,30 @@ static void send_data_and_verify(char *sched, bool =
addr1, bool addr2)

[ ... ]

>  	if (addr1)
> -		CHECK(has_bytes_sent(ADDR_1), sched, "should have bytes_sent on addr1\=
n");
> +		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
> +		      "should have bytes_sent on addr1\n");
>  	else
> -		CHECK(!has_bytes_sent(ADDR_1), sched, "shouldn't have bytes_sent on ad=
dr1\n");
> +		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
> +		      "shouldn't have bytes_sent on addr1\n");
> +
>  	if (addr2)
> -		CHECK(has_bytes_sent(ADDR_2), sched, "should have bytes_sent on addr2\=
n");
> +		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
> +		      "should have bytes_sent on addr2\n");
>  	else
> -		CHECK(!has_bytes_sent(ADDR_2), sched, "shouldn't have bytes_sent on ad=
dr2\n");
> +		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
> +		      "shouldn't have bytes_sent on addr2\n");

[Severity: Low]
Should these updated checks use ASSERT_EQ() or ASSERT_TRUE()/ASSERT_FALSE()
instead of the deprecated CHECK() macro?  These are the last remaining
CHECK() calls in prog_tests/mptcp.c, so converting them also allows
removing the file-scope duration variable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224083732.3480=
622-1-kalpan.jani@mpiricsoftware.com?part=3D2
