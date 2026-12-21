Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860325;
	b=SfDt8LEEAZSAfoJq04hD/vNdYs3PZLfsbnM3VI0NGb+aVKPAgdqiXlXpy8S02gwMntMH
	 zP9cTtB5M0NhfEl7I2YN4ziP78Ygg2Enmrwha+SBHW2drcehGAP59/4tdNdaSNGmstz1n
	 AefMSC1P3iBAixyI+jzNrnGQjw7WZnYHfnzeyJjcbRIlc0CaEgIFIlu27LyAWEFDGLK4L
	 PxDr7q+NOFIs5+kDfloXcI1KW0sYhZV9MmnM/X6Ex6bRcNfqe5j7HI+K4eKoCPJVyvtKy
	 ee5KSPghjJwq02fSB1ol+RPZ5nRT2InrNFaSYGWWQe78LpBQEMCluUSOFrtmIByChqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860325;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i0+FNulzC6fiCQyw+8lNIYSy3WMlDx6EFc9Y1xDT0BQ=;
	b=kqOmkTX3ukXLIkqEG8zdwdFnqXLCTWZHe9tDeqNBOvM9BiNVSNzEwWpwgDZHfDEL5k+/
	 wFKL2No3xRV3lfYTHd0zT/KT9WP6fykN7gsUw2ZCpO3Uw6BqB2JP0FVkgYHrEzhIsJA1m
	 A6H3MmNsArmlv+2mVk4r/5qWQcJ59NV4AaKmHiIQcPZdgtTEHtkidn5UHWLKObOaugLeI
	 inHu2ehZ/t00Gcr/YOs/EpAc5rDX+7/WXgNm0fLrgJwP6a7BVeQirxUEe3uEhnI8RXWu/
	 aSqcLoaKCD07cbIShqH8QWHSUCBav7F7IP9LYmXk1IZaCWWHbyR3jZXzi2gA9Padxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5b5XzUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7F2606A6AA
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5b5XzUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A471F000D9;
	Mon, 21 Dec 2026 13:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860325;
	bh=i0+FNulzC6fiCQyw+8lNIYSy3WMlDx6EFc9Y1xDT0BQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D5b5XzUAiVjQOxt+BlaOoGwAv5sIuoBdf2qU1BP5DYIO+dd1Gb8Drnx4R/iFTWpP9
	 kHJLnTlJ3hE8DkGPN1CWEtUydv8MuU1w7UzOcCa4l4qmx9ERX0yqTMMiEGLIAhq7Oa
	 cR9vS9UalS8V2TBolD1rL+5sg2VAGWardN859LzC6AOB9UXOW0rxPmSMSHLh0ZfWci
	 8+BsMl1B7SerR55wyb8KdsDK3bD9FzrigBpRaasEIN7DphHgU+x+pfiBX4qcPRHUQf
	 6LIiPyR7wzFxewzLb2LdZsIVcKuQ2l9SER4ECUhBCH7l94ub9cl79hG55MTbmAGYgq
	 RnUM0pL95Arag==
Subject:
 Re: [PATCH v17 2/6] mptcp: remove redundant orig_offset in carve_data_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:44 +0000
Message-ID: <179786032442.3145.3042507195700734012@kernel.org>
In-Reply-To: <55ceee4bd01d39c4bc417aee24f4032eb47912fd.1797725557.git.geliang@kernel.org>
References: <55ceee4bd01d39c4bc417aee24f4032eb47912fd.1797725557.git.geliang@kernel.org>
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

- [Low] The From and Signed-off-by addresses don't match.

--

mptcp: remove redundant orig_offset in carve_data_frag

This commit drops the orig_offset parameter from mptcp_carve_data_frag() in
net/mptcp/protocol.c. The function now reads pfrag->offset itself. Its only
caller, mptcp_sendmsg(), is updated to match.

> Author: Geliang Tang <geliang@kernel.org>

[ ... ]

>     Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the Signed-off-by address are
different. The author is geliang@kernel.org, and the only Signed-off-by uses
tanggeliang@kylinos.cn.

checkpatch.pl warns about this with "From:/Signed-off-by: email address
mismatch".

Could the same address be used in both places? Another option is a
Signed-off-by with the author address, or an explicit From: line that
matches the existing Signed-off-by.

The code change itself looks fine. mptcp_sendmsg() was already passing
pfrag->offset as orig_offset, so behaviour is unchanged.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
