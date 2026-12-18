Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555446;
	b=yg/rPeV1zqX2oF1WCZh2bpcqLZTlcct0UXZm8N7bKNYIVtXkDFUP2WZr39QmmpcAyLmc
	 Odt9ZExprPywJWS6ftU0vJDK2JUqFU2RsMTUO7tbWYyHDiVQRdwW7OdSNsyPpPsNA88fc
	 or9Aswupi/gt9qEsI0Q7M8uReNVjaVyYgeYBnmwqMWHr8+SSyoJibpeZ6nu7u3SrGOAmv
	 To341pvKiXfxougjqH0Ls+J343BOKlze94Tm0DsAAy/bGeWvM+mClTK5ATyWEzDZIn74C
	 6XPcYTiZuDytFj588KbcSfXGuXxlHZf131CgCfDyLQPUGeLeJXh7iiUlJALv9TuSwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555446;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3MfzRVBy1jPbP+Th5SJ52lUdIDxAhIL5lBU/mZBwQb8=;
	b=rpJYj6PP5YMFOpDEFVcbEDJFX+01aQStX1hW5MYdqoIXrChuBkPIxCBFXGHLoRqOiDUu
	 hgeUISXhzycczALtDaErCB8qLhraZ/V2UAPH843G5ZCxdVEymzaK4+ifXLdQfruPS56gJ
	 UghTeAw7ghNJ5OwQa5U9oYzKNE08gqaLaNFj6v9Fcw8CCMeKc54Q4uUi/l1ptGr5temA/
	 w0PFfsrH974EvFD16LJVpSqkGb/SSOsW4eGhEO/L4YBvI3X2vF5g57Kq1NBGRFMoFQKvp
	 iAlHdShUAGN905P9lOlQdYmeZOuknBM1SXyOgG3irQ5VPNVDBDAkulDXSGqeaHmmxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4DkjKug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16E9606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4DkjKug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2141F000DC;
	Fri, 18 Dec 2026 00:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555445;
	bh=3MfzRVBy1jPbP+Th5SJ52lUdIDxAhIL5lBU/mZBwQb8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N4DkjKug8UXOmjMOHYHZTwz8UWoHjIpkGT4+9vJGYeF2563hhSqEYjncPdeFRNSop
	 4AAZ5JHiLdQkbX9KK+H/Zqb0ygZ+H/smGJHf41wcXbNXGESdJ560C+gisNHbPcXFQP
	 TYaT8r7lhyKG+uJbXi1DDwEGbtQqsYxqNY61ho1f7ohLJeuk5SNGSxAAgzZD4ygJ9r
	 KRw4ubtEeZVIFH6yE30VkixZOi43IUtn5BRwThyMUHdXmlVA1f89zHZr54ui/MW/Cz
	 Gl3UmnamVYA9BOCBxGvbAv40N22itHUYdUUsYfMLR/U98C2w74J9L89wZJ813wxeH/
	 sIWaMBU826rbw==
Subject: Re: [PATCH mptcp-net v5 04/12] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:24 +0000
Message-ID: <179755544484.3145.7624561173617993506@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-4-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-4-df1a58dd66f9@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The concern: the new negative check in userspace_tests()
  (mptcp_join.sh:4218-4223, ID0 subflow from 10.0.3.2 must fail) and the…

--

selftests: mptcp: join: new ID0 subflow from the right IP

This patch updates the "userspace pm create id 0 subflow" test in
mptcp_join.sh. It now checks that creating an ID0 subflow from 10.0.3.2,
which is not the initial address, fails. It then creates the subflow
from the initial address 10.0.1.2 and expects the initial address not
to appear in the dump.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 4c045532f1370..165265b628f7b 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4214,10 +4214,16 @@ userspace_tests()
>  		wait_event ns2 MPTCP_LIB_EVENT_ESTABLISHED 1
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> -		userspace_pm_add_sf $ns2 10.0.3.2 0
> +		# from an IP not linked to ID0: failure expected, no new MPJ
> +		print_check "id 0 subflow from another IP"
> +		if userspace_pm_add_sf $ns2 10.0.3.2 0 2>/dev/null; then
> +			fail_test "unexpected success"
> +		else
> +			print_ok
> +		fi
> +		userspace_pm_add_sf $ns2 10.0.1.2 0
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
> -		userspace_pm_chk_dump_addr "${ns2}" \
> -			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"

[Severity: Low]

Suppose this runs on a kernel without "mptcp: pm: userspace: properly
handle the ID0 case". Would the new check in userspace_tests() then
report "unexpected success" as a hard failure, not a skip?

On such a kernel, mptcp_userspace_pm_append_new_local_addr() starts with
an empty list. It would accept (10.0.3.2, id 0).

The empty dump expectation has the same dependency. The guard in
userspace_pm_chk_dump_addr() only checks that the dump feature exists:

    if mptcp_lib_kallsyms_has "mptcp_userspace_pm_dump_addr$"; then

That symbol is older than the new ID0 behaviour.

This may be intended. Bug-fix checks in this file are usually not gated.
One example is the extra_subflows underflow check a few lines above, in
"userspace pm create destroy subflow":

    # check counters are not affected by errors at creation time
    userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null

This patch also has a Fixes: tag, so it should be backported together
with the kernel fix. If a guard is wanted for older kernels, could these
two checks depend on something like
mptcp_lib_kallsyms_has "mptcp_pm_userspace_created$"? That symbol is new
in this series.

>  		chk_join_nr 1 1 1
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
