Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343764;
	b=wATCp7R2MlkIEY+bH8s3oLn4SvIwXAEWOYuZ5lb0cjTOPJcRkRrb9lzHQgpzvpEbvK7q
	 c00vKKIbtlNM8G82vcMYPNqE8YjrdsWzPbY4cd7kQ0U2QtkBG7y974HteEzQOAlGz9ukU
	 ZlzLwsYN7dc+KiSLWpQpquNLxDcW4roRKtSls5WMjSqNB2KBlMAj6PfQduXa1DEcSl92M
	 zcWpOd4p7XHPRHld0rU2TV8iqaAYuBdz5QoUTDNI4y+Ipa/y4odgFbM65lf9ThXb0LNLq
	 75OagxjbmX35We+AE2ffupk1kKVO1N/zLfkLif9pbArMI6QFu/cP7iBaWmvB1tat47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tmiTb4FewFLRcXtN8Iiuj4LSlNsntRdQdn7ZG+bPzIc=;
	b=M7GRYp8bDdXq5mnpB2YcBvBMi4kPXTr9FF/2GTexAId7tG5qa7GLzynqw82U3jfZLnHY
	 ZEoOsPtXOiTvx/ctPG9Z3GYO775n09cEMsxGyu8XPf1mFQbgTe43xIdmyo+7+JKEabTbB
	 81unCBtjT+IwakPGmevw6mR2/bg8dkyks7yU+A5ludeN4hdcOkpobvv741kGCR3VlbrSw
	 TNHoqsXjOfpoeSIf06HboOvF76SRIe9gv6NksD5O/JHRSqpQSfhndXoBRYl9D0wSAUcLH
	 z5eXyDWzIFtlWB4aQ9TQrFaAzUG+qnEFX+y6nWblbBdWla/frH3rYqqro6Ph1y+77NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnIzrqGO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B16B606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnIzrqGO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74681F000C2;
	Fri,  4 Dec 2026 00:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343763;
	bh=tmiTb4FewFLRcXtN8Iiuj4LSlNsntRdQdn7ZG+bPzIc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DnIzrqGO4eSLGw2+KplVUvrUY5eyVl/cjV7GjNpw82Jzk1w7tZU/dmwfF1nrAd7kj
	 zGGxGaOnZF2G4wd/qcAEJbnH/ntlITbNst1aseJEa8zlryuoZopH5T8hvs6nOBEtxG
	 o4Q90HD1/k/BeW/Xyq/6mjgK6mCWRtRLdiiqN89smGvko4XvMuDIf0WDiaKljS4N4J
	 9IiOLEGeg9g8EDkntFsvIf5vwXBLKA1FpqVCDe7u1V7E2BAK2ReBvK3Axw4fB+E6zg
	 Ei5gTpSJzcunmLGpAwgs2ldtEHO4OUomnbJ5XHDFXz5QwoGwEBKCp5EB+zSnxbwD3t
	 UFt/76hElqfRw==
Subject: Re: [PATCH mptcp-next v30 2/9] mptcp: extract mptcp_data_fin helper
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:43 +0000
Message-ID: <179634376320.3143.17616453136051940798@kernel.org>
In-Reply-To: <73849bd7232a93194771d82596540ec6ea148037.1796202728.git.tanggeliang@kylinos.cn>
References: <73849bd7232a93194771d82596540ec6ea148037.1796202728.git.tanggeliang@kylinos.cn>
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

- [Low] The commit author is 'Geliang Tang <geliang@kernel.org>', but the
  only Signed-off-by is 'Geliang Tang <tanggeliang@kylinos.cn>'.

--

mptcp: extract mptcp_data_fin helper

This commit moves the rcv_data_fin and ack_seq == rcv_data_fin_seq check
out of mptcp_pending_data_fin() into a new helper, mptcp_data_fin(), which
does not check the socket state. mptcp_pending_data_fin() keeps the state
check and calls the helper, so code such as mptcp_inq_hint() can test the
DATA_FIN condition in any socket state.

> Author: Geliang Tang <geliang@kernel.org>

[ ... ]

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address does not match the Signed-off-by
address.

The author is geliang@kernel.org, but the only Signed-off-by uses
tanggeliang@kylinos.cn. checkpatch.pl reports this as
FROM_SIGN_OFF_MISMATCH.

Could the sign-off use the author address? Alternatively, could the patch
carry a From: line that matches the sign-off?

Other patches in this series have the same mismatch, for example "mptcp: add
missing memory barriers for rcv_data_fin_seq" and "mptcp: use SOCK_DONE in
mptcp_inq_hint". The co-developed patches in the series sign off with
geliang@kernel.org.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
