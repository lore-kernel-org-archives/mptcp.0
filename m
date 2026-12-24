Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075396;
	b=oBBamEVbTNo+verOXdYp89VoefYTlGxyj9BrCOt1jgXX9GX4LHdZ2HTEMgpYgMB1poo2
	 +tz0WS8XhuWbQzsQ3dAO41FBSHBoo+wPFMnRARXI4bDIr1cAlGkaesfu93L9bT3tO7T80
	 yD7++D89xYOGQw6rSEC6QTW+lX25EUcLfphuvAlx5wUyN4OsgoBqFTAhwv845G/vmvqm2
	 CyZafIGfajdGxPZ3QYWcQ23T0omxJjpiH9Xt9cmxoEZyVUa/ax2YX6fWmG/xbdzCnQRJh
	 NCVEh6aaCoYkAA7jJAL1K8C6OrGQXHTMFo3UQNVtihBfRB0dFrj3NzlNi7svcuJAP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075396;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wdhkFDnAj5ZIa3+hOULTfQECo4O8jJIG/FTZ2fC1I9I=;
	b=Wgkowgmu+YraQ2V1hJIBIo06GD4zm/xM9PHxayG9HGwAEXlprjJ+GCxmJ4IZYc+JnqoK
	 uLG+nDR8QEYB3v3jZMfWj98r0goCD7b9FWKUzwUaEAjagkJolTF87ZS4+iJG3mGxkLytR
	 EXcLhmyhmLujwtTozmRYgSkRxzrOC0NfLR9lll20d47qEy6jqlv3lf0IjACUtcWtPOdJA
	 mH8OygjjwPNEdFo6benfmqL5VEJT26oF16Rzdg83o7lfpP4qqnrYH60h4waNvHFsaTBWK
	 uGvjvbb7HQYq43LImGNrgKna5B4esgJ+IOU6NJE7sZ78lwivg9DuxvSnRY56qwBsShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMSt2hC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953D2606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 01:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMSt2hC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089D41F000D9;
	Thu, 24 Dec 2026 01:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075396;
	bh=wdhkFDnAj5ZIa3+hOULTfQECo4O8jJIG/FTZ2fC1I9I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WMSt2hC+NXd3r5nLskQZ0lVFUZ4dwIc7Xyrw/KgnCE9cAMeJmODSVK+HWBjXcFCYg
	 CGK/MzJDRk1KRjo7IZGUay8EkCNXY305gKKV4fG303ihy/1WWwMXez5UneSHwZRle2
	 9q2ZAF7tOsZguuCNtiRsvpoFvUPf17f2y5AzhJ8cbkOXE9uKc7NqfE3I2CQVQezOWo
	 IPbw3JRatBGFuu0Agsmi8VEmzX4XpLlunYzrkmDJuW9dFBQme37qUv38eYg5hNqMz/
	 PiHOAUcASSZGAuFNKagJIdEuvBxZD6GGh5rWc4Yjzwjov3iCGtMUBw3nAL3MKz6kQP
	 kwpUxS6CJMoCg==
Subject: Re: [PATCH mptcp-next v19 2/7] mptcp: remove redundant orig_offset in
 carve_data_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 24 Dec 2026 01:23:15 +0000
Message-ID: <179807539551.3131.5023639149481233009@kernel.org>
In-Reply-To: <ae334f96369ab07765807085054c6169b84db69a.1797932095.git.geliang@kernel.org>
References: <ae334f96369ab07765807085054c6169b84db69a.1797932095.git.geliang@kernel.org>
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

- [Low] The commit metadata has a hygiene problem.

--

mptcp: remove redundant orig_offset in carve_data_frag

This commit removes the orig_offset parameter from
mptcp_carve_data_frag(). The function now reads pfrag->offset itself.
The only caller, mptcp_sendmsg(), is updated to match.

> mptcp: remove redundant orig_offset in carve_data_frag
>
> mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
> parameter, making the separate 'orig_offset' parameter redundant since it
> merely duplicates pfrag->offset.
>
> Simplify the function signature by removing this unnecessary parameter
> and directly accessing the offset from struct pfrag internally.
>
> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the From and Signed-off-by addresses don't match.
The author is:

    Geliang Tang <geliang@kernel.org>

The only trailer is:

    Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

checkpatch reports this as FROM_SIGN_OFF_MISMATCH. Could the author
address or the Signed-off-by be changed so they match?

There's also a small wording issue in this part of the commit message:

    "directly accessing the offset from struct pfrag internally"

There is no struct pfrag. pfrag is the parameter name, and its type is
struct page_frag. Maybe this should say "from pfrag" or "from struct
page_frag"?

The code change looks correct. The only caller already passed
pfrag->offset.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 4a078f5781a33..e38bedd5c221d 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -1312,9 +1312,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
>  }
>
>  static struct mptcp_data_frag *
> -mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
> -		      int orig_offset)
> +mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
>  {
> +	int orig_offset = pfrag->offset;
>  	int offset = ALIGN(orig_offset, sizeof(long));
>  	struct mptcp_data_frag *dfrag;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797932095.git.geliang%40kernel.org
