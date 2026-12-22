Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953630;
	b=E9nX74arxY/5BGh4wP8HWqXiSf7VfGcLfFe4sOYlU45MFB8N04/eqOBe2SCnS5IEZOjY
	 HpMEM1VTYcHsArjKS6js3Ukzj6xU+T/+C0/s0L48Zd1ZFDNiWKxcFvMMCOCOY7sWwipTS
	 DBxbRNDlRo4CSRVB5Z9O6ZUaGHCWFSM4dGCbV0H2fWZLr0n3TVnHgGmbVqq2phqx0BgpN
	 Hkqhsdv/t8CmyYpfrNHnq9dO7xljaC7rMa8LPBHFAJYzNLSz9msr34vT8BC3dEkCLUI0y
	 gM7NcEqJ4yozdREzL6lNMsebb1rANbfAdl9D8ROYGXsjfqyqonQAzyC/8M7f4F/yBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953630;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CLQQupzspWNWr/x4a5uErf/iOjfCtZGEj3nN9tdVths=;
	b=ngNNAgdzWR/CZ0GGpCcTak8bXblHumZsGUyLvp34VmIi0lPnjnqNAU0M1EHdS7xQrSe7
	 TAMjOoYzKMD2C2lSOLcJrpJvKWW4FVaoXewx+M+oOi346fDWvioSBgToUts2/ydHcciP6
	 Am2NgaVIonT1ArdGu+TI+xZI+1CS5zw7rM0zzsapxP7QsTGXFNnICWgrNqY7it8MBl2um
	 yS8Jk1m2M9BXlodeQO3yeYxUb4iaEruGgqSyrLRL8CM//ZHvE4ruUmOwISBu88k/gEC4B
	 HiVD7QEmzJ3HbdgUBaRS+87Mki+9+Rf5usPiClQdX1wXlD4MIAmqZZHqgSnzxWaMGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcNg9tHo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F78606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcNg9tHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9171F000DA;
	Tue, 22 Dec 2026 15:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953630;
	bh=CLQQupzspWNWr/x4a5uErf/iOjfCtZGEj3nN9tdVths=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BcNg9tHoRz6otT5bv0MnUihiN8hPjqf5Zb8WD09z2xrLXgRK5PDrTQ8IwaY8nb+Y3
	 gFwZZGlsV3t9LjS0NGitj5feGMd/0b+G8chinRqCx9YAjraf4Jb1k7+IZNEwj8imp3
	 Lcl2XbzxU9TnwAA7kGZbD0k3TuW7VEUPW0kvJtUOg/pOmb1I7Txct291pEEuY6zF9q
	 uOzo0Wb6YhbJbivrytgJWRs15n43iQgmFZlLpew9jC928Ou7MhAOcZAQW9/P8Axio8
	 gObrO4tCFp+1iOk8dONSOZPZpx5HurqcrsYaRMxQHDQQDLgLjEzlE8ldSO+kOtNKFY
	 6aq0GMpUoi9EQ==
Subject: Re: [PATCH mptcp-next v18 6/7] selftests: net: msg_zerocopy: add
 mptcp support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:50 +0000
Message-ID: <179795363015.3131.4868113626841244994@kernel.org>
In-Reply-To: <b9fa11d7a5ec6c4fbf9031421f90be1b4a474624.1797818330.git.tanggeliang@kylinos.cn>
References: <b9fa11d7a5ec6c4fbf9031421f90be1b4a474624.1797818330.git.tanggeliang@kylinos.cn>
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

- [Low] When tools/testing/selftests/net/msg_zerocopy.sh is run with no
  arguments, it now reports SKIP (exit 4) in cases where it used to…
- [Low] The commit author is "Geliang Tang <geliang@kernel.org>", but the
  only Signed-off-by is "Geliang Tang <tanggeliang@kylinos.cn>".

--

selftests: net: msg_zerocopy: add mptcp support

This patch adds "mptcp" and "check" modes to msg_zerocopy.c. The "check"
mode probes for MPTCP and MPTCP SO_ZEROCOPY support. The default run of
msg_zerocopy.sh now also covers MPTCP over IPv4 and IPv6, merges the
skip and fail results of the sub-runs, and adds an extra zerocopy round
with SG disabled for TCP and MPTCP.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the only Signed-off-by uses a different address from
the author line (Geliang Tang <geliang@kernel.org>). checkpatch.pl reports
this as FROM_SIGN_OFF_MISMATCH.

Could the author address (or an in-body From:) and the Signed-off-by be
made to match? The other Geliang Tang patches in the series seem to have
the same mismatch.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..ad7236e72da16 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh

[ ... ]

> @@ -27,10 +30,17 @@ readonly path_sysctl_mem="net.core.optmem_max"
>  if [[ "$#" -eq "0" ]]; then
>  	ret=0
>  
> -	$0 4 tcp -t 1 || ret=1
> -	$0 6 tcp -t 1 || ret=1
> -	$0 4 udp -t 1 || ret=1
> -	$0 6 udp -t 1 || ret=1
> +	for proto in tcp udp mptcp; do
> +		for family in 4 6; do
> +			"$0" "$family" "$proto" -t 1 && continue
> +			rc=$?
> +			if [[ "$rc" != "$ksft_skip" ]]; then
> +				ret=$ksft_fail
> +			elif [[ "$ret" == "$ksft_pass" ]]; then
> +				ret=$ksft_skip
> +			fi
> +		done
> +	done

[Severity: Low]
Does this turn the default suite result from PASS into SKIP, even when
every tcp and udp sub-run passes?

On a kernel built with CONFIG_MPTCP=n, check_mptcp_support() exits with
KSFT_SKIP. The same happens on any kernel that predates "mptcp: handle
so_zerocopy in setsockopt", because SO_ZEROCOPY on an MPTCP socket returns
EOPNOTSUPP there:

    if (err == EOPNOTSUPP || err == ENOPROTOOPT)
        exit(KSFT_SKIP);

The probe block in msg_zerocopy.sh then exits $ksft_skip for both mptcp
sub-runs, and this loop sets ret to $ksft_skip. This would hit anyone
running current selftests on stable kernels.

The existing tcp sub-runs also depend on ethtool now. If ethtool is
missing, or "ethtool -K veth0 sg off" fails (stderr is discarded), the tcp
sub-run exits 4 even though its earlier rounds passed:

    else
        echo "SKIP: sg off round (ethtool failed to disable SG)"
        [[ "$ret" == "$ksft_pass" ]] && exit "$ksft_skip"
    fi

The commit message says the SG-off round is "skipped if ethtool fails".
That reads as if only the extra round is skipped, not the existing tcp
sub-run and the whole suite.

Failures still come through in both places. Only the PASS vs SKIP result
changes.

Could the commit message describe this change in the result? Or could the
SG-off fallback skip just that round, so a passing tcp run is not reported
as a skip?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
