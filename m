Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784509;
	b=to37EH5DFV+gyOZSSaj70FpvR8ZTW4V+4UgfaJv7QLALP7LznUeJdPVhKCcJgmfEzpuL
	 AAx3AZuooxacmfx0j24cCx9weWPPXUGg/01j9D/999NCXwRXpk+9EfKTGtrfmqsWyW+AW
	 BO9B9MyIJJkLlarfCw/PLNtS0Thh5VboznjyEdfhCvHgnVNrJicCf0IbSBhtWFCKmDKkn
	 0OEo/VtCbXd2guVpmE2/srE7eyasHwZT47GA28kRCacsqt5rIKNXt/xa86Naf1frtRc5M
	 EZm9HNKUOmR7TTDdEL+VCrzGFqD7pa4xDmvf0A4rwSpZ0SB//xAzMKmy3YPl/PU4RCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CyO+SjJO5fm04h1iGfXoNfaBtzKVPLgTTkSApMv7MIM=;
	b=FcIUT2D1Nhmlah0TJce4d2nUqX4logz4nQPn52+2epM2QOVkfOmUUgRkYhGjR16NUrLc
	 YiQefFvTR7ieU5BwfbjEGpLPVlbkCLGq21MdzX/SFXYIbu0FFPDuQMjTx4wMLmLk1LBqH
	 Vc2gWVcYcJ/9En407cwA2Iol0Glm1+56bx637riXvSPAsksCHClIbKvBo7qd84KWXyViy
	 9qxbWiSnhx1fdXw0y53fA5csk5VXsBgcGUUWx42Ztoqo+3qc9/DH51ViPuHaQ3Si4U1R8
	 8s+DpE3bk9B4rWGAd76xaGtV9tcFZ5s4esBRQdSl5S4gO4Pk164Wv0y8FVr8H8qjUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESEJZqXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CE9606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 06:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESEJZqXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BD381F000CA;
	Fri,  1 Jan 2027 06:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798784508;
	bh=CyO+SjJO5fm04h1iGfXoNfaBtzKVPLgTTkSApMv7MIM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ESEJZqXri44S7M49BIn5hEix5r8Vq1v7qpd0wi76M7p8hp/GNnf7xiN/GngZg39Nw
	 QcfvE6A4Bg/kiiBmU/sqEotrv1fkEGBTVsWdyKr+7oAC2bQbk2DwC5ppR33Djq47Iu
	 RGmU2abUU4WkHsF2NO1wmg4Mbl6ziROppFFzRPYGjDHPdNdEUWQsa6KLi8eDphCdSf
	 Cm/xKhHSswA7S4HFtx7T9jgOcF2jojGe1cwukVSJ4yKBWapD9t415V9i5uYQMQmE6x
	 xxcPlDd9H89NMaocPMNC9HEyJKphGIao4B5ePSfK/x6+ElgktkmydYHzxq+Qk5c+hr
	 EpB6R4naYHlhQ==
Message-ID: <sashiko-outbox-294530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v11 2/2] selftests: mptcp: bpf: exercise the
 subflow avoid flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20270101060105.465640-3-kalpan.jani@mpiricsoftware.com>
References: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
 <20270101060105.465640-3-kalpan.jani@mpiricsoftware.com>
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
Date: Fri, 01 Jan 2027 06:21:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: subflow setup race in send_data_and_verify()
- [Low] tools: post-headers_install mptcp UAPI headers break
  ynl-regen.sh
--

commit 6448b339e5b200f74de370fe213ed721d743cd7f
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

selftests: mptcp: bpf: exercise the subflow avoid flag

This commit adds a BPF scheduler selftest exercising the MPTCP subflow avoid
flag, copies the MPTCP UAPI headers under tools/include/uapi/linux/, and
updates the MPTCP scheduler tests to verify per-subflow byte counts via
MPTCP_FULL_INFO.

[ ... ]

> diff --git a/tools/include/uapi/linux/mptcp_pm.h b/tools/include/uapi/lin=
ux/mptcp_pm.h
> new file mode 100644
> index 0000000000000..6e38dfc9f258c
> --- /dev/null
> +++ b/tools/include/uapi/linux/mptcp_pm.h
> @@ -0,0 +1,153 @@
> +/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-=
Clause) */
> +/* Do not edit directly, auto-generated from: */
> +/*	Documentation/netlink/specs/mptcp_pm.yaml */
> +/* YNL-GEN uapi header */
> +/* To regenerate run: tools/net/ynl/ynl-regen.sh */
> +
> +#ifndef _LINUX_MPTCP_PM_H
> +#define _LINUX_MPTCP_PM_H

[Severity: Low]
Will the stripped _LINUX_MPTCP_PM_H include guard break
tools/net/ynl/ynl-regen.sh?

ynl-regen.sh matches the YNL-GEN uapi header marker and checks the file
against ynl_gen_c.py, which emits _UAPI_LINUX_MPTCP_PM_H.  Because this
looks like a post-headers_install copy, ynl-regen.sh will flag it as out of
sync and rewrite it.  tools/include/uapi/linux/mptcp.h similarly drops the
_UAPI_ prefix and #ifndef __KERNEL__ block compared to
include/uapi/linux/mptcp.h; copying both headers verbatim from
include/uapi/linux/ avoids the mismatch.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/mptcp.c b/tools/testi=
ng/selftests/bpf/prog_tests/mptcp.c
> index d77c9f8c53c75..2e102228c5159 100644
> --- a/tools/testing/selftests/bpf/prog_tests/mptcp.c
> +++ b/tools/testing/selftests/bpf/prog_tests/mptcp.c

[ ... ]

> @@ -676,8 +694,9 @@ static void send_data_and_verify(char *sched, bool ad=
dr1, bool addr2)
>  	if (clock_gettime(CLOCK_MONOTONIC, &start) < 0)
>  		goto fail;
> =20
> -	if (!ASSERT_OK(send_recv_data(server_fd, client_fd, total_bytes),
> -		       "send_recv_data"))
> +	if (!ASSERT_OK(send_recv_data_with_mptcp_stats(server_fd, client_fd,
> +						       total_bytes, &stats),
> +		       "send_recv_data_with_mptcp_stats"))
>  		goto fail;
> =20
>  	if (clock_gettime(CLOCK_MONOTONIC, &end) < 0)
> @@ -686,14 +705,30 @@ static void send_data_and_verify(char *sched, bool =
addr1, bool addr2)
>  	delta_ms =3D (end.tv_sec - start.tv_sec) * 1000 + (end.tv_nsec - start.=
tv_nsec) / 1000000;
>  	printf("%s: %u ms\n", sched, delta_ms);
> =20
> +	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {
> +		close(client_fd);
> +		goto fail;
> +	}

[Severity: Medium]
Can send_data_and_verify() race with asynchronous MP_JOIN establishment of
the second subflow?

After connect_to_fd(), only the initial subflow exists; the second subflow
is created asynchronously from the PM workqueue scheduled by
mptcp_pm_fully_established().  Because address_init() configures the veth
pair with no delay or rate limit, the 10 MB transfer can outrun MP_JOIN:

send_data_and_verify() / server       PM workqueue
connect_to_fd()
                                      mptcp_pm_fully_established()
                                        mptcp_pm_schedule_work(...)
send_recv_data_with_mptcp_stats()
  send() queues 10 MB on subflow 1
  getsockopt(MPTCP_FULL_INFO)         <-- num_subflows =3D=3D 1
                                      MP_JOIN completes (subflow 2)
ASSERT_GE(stats.num_subflows, 2)      <-- spurious failure

If MP_JOIN finishes after send() has already queued all 10 MB on subflow 1
but before MPTCP_FULL_INFO runs, stats.num_subflows is 2 with zero
bytes_sent on subflow 2, giving test_avoid(), test_first(), and test_bkup()
a silent false pass without exercising the scheduler.  Waiting for the
second subflow before starting the transfer, as run_subflow() does with
send_byte() and wait_for_new_subflows(), would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101060105.4656=
40-1-kalpan.jani@mpiricsoftware.com?part=3D2
