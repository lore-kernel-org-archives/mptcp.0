Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766741;
	b=Slx+CuYlwJq+RWDNXV9P+yPBlG50Ai2MOXd4m94hb5HCc5atogw7i8y/nX+21YKBUJMX
	 k2KVHRDdxtwRfgM6EH5SP15GgPmsGlZzUal1GexgMRpDgCKAvVyliJ74Q9QCdvphJbUoJ
	 zpRoyiYKku/SRipnBa+F+frLTEXdnmMSpD1/Yrptyt83IV3aOD4PcQKKKTvtOgkq3FqRF
	 swZ78Wd3A51tEIL0qmTFyi3JCOaxu4YMG8dcOQpxaEL6mW/jubxe4x85MjB56jbRCRJbY
	 MnG/0Wlp9Z0+zyWU3IzwDIbYfE9EG7Cv8HjD9y5jGW/jNMZbrzK9Fi2e41lH/VgZQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766741;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HuwRU61BQwHARR/1xcPv7Zk/gNfGhfv62J/38HUaMO4=;
	b=t8niGUZ3GXfcawlhTloospJlYcZisLbpxEQQ1sMLFYf6fB9T6+3BO4LbVYFNFfwslEWr
	 2RfO8eMdsocf5AFb9WyhqA+nV0UiLX+jvYf4+1t7ALrLXq41/DRsL21vVWPFSC2XaBVxV
	 J2s8x8CohkJoEkcC9buVDTrSV3f0wegVEA+UfmREXndXpus/1ZB/RwBckhh6GvrtZHfv8
	 YqxosZCm2jESQo+vVA/9bwXWYnUe5EyQMqxyiqZvCqw64Ll7/HPxJODY475Sku/q2FaDt
	 LyMCrS44iP0Eg++WOZsX0JXUsckS9mEqs/NeObLDp/G26t4gEQoigYRFNWcjJsAt7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htR5dNUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D83606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htR5dNUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3001F000DC;
	Sun, 20 Dec 2026 11:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766740;
	bh=HuwRU61BQwHARR/1xcPv7Zk/gNfGhfv62J/38HUaMO4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=htR5dNUErK2mZ0lAN4R/K9ccbuPnkKFLElM+CUre5k89EFDHR28mNaM+OGy5Akh3g
	 FqI088G1nhkZpavWKtiFfeH2BnVh9CK8bDnmoqTTYUq7X8Mzia6Al1Yvyiqu/6KtGI
	 l8jXdImNzhc0ioErUgjlNMV3FqFl7efSkzgShAbdOtm4UiC4DCnBDSNgKByh+WzxCD
	 bMOpVVGKUmdYfHbDZLYVN3Ss+N7aYOteYu9nOXurvZVkNU5KprFInnSHlXRfG+LPJz
	 UnZWO+NdwhvLz9iGjdPD+ukV61VKYWVJwnSdSrWxMiUQQGPjIlSv8jYAkGNQrCC7lz
	 Ze58kYcCp7PNg==
Subject: Re: [PATCH mptcp-net v6 04/15] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:00 +0000
Message-ID: <179776674005.3145.16757923652895012054@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-4-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-4-97023dab5c3e@kernel.org>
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

- [Low] The commit message does not name the kernel commit that the new
  dump expectation relies on.

--

selftests: mptcp: join: new ID0 subflow from the right IP

This commit updates the userspace PM "id 0 subflow" test in mptcp_join.sh.
The test now checks that creating an ID0 subflow from 10.0.3.2 fails, then
creates the ID0 subflow from the initial address 10.0.1.2. It also changes
the expected dump so that no address is listed for the initial ID0 entry.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 4c045532f1370..165265b628f7b 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4214,10 +4214,16 @@ userspace_tests()

[ ... ]

> +		userspace_pm_add_sf $ns2 10.0.1.2 0
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
> -		userspace_pm_chk_dump_addr "${ns2}" \
> -			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"

[Severity: Low]
Should the commit message name the kernel change that this new dump
expectation depends on? The message says:

  While at it, fix the dumped address: the initial address is not supposed
  to be dumped, similar to what is being done with the in-kernel PM. So no
  "extra" addresses should be printed there.

The empty dump is only correct once "mptcp: pm: userspace: don't dump
initial ID0" is applied. That commit adds this filter:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_dump_addr() {
    ...
	if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
		continue;
    ...
}

Here is_init_id0() returns true when entry->addr.id == 0 and
entry->addr.port == 0.

The only kernel commit the message names is "mptcp: pm: userspace:
properly handle the ID0 case", which explains why the 10.0.3.2 attempt now
fails. If only that commit is applied, the ID0 entry for 10.0.1.2 is still
in the local address list and is still dumped. The "id 0 subflow" dump
check would then fail.

The wording "fix the dumped address" also suggests the old expectation was
wrong. It actually matched how the kernel behaved before the companion
commit changed the dump.

This patch has a Fixes: tag and may be backported. Could the message
mention "mptcp: pm: userspace: don't dump initial ID0" explicitly? The
"Moved after the patches it depends on" note below the cut line won't end
up in the git history.

>  		chk_join_nr 1 1 1
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
