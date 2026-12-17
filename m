Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534884;
	b=mTcvQm7MJbMxPU9Bdy++w7vuvYip+6LVWSuZUkXkkj3HRqiFBJbFJywpq69rBzEaG7Hx
	 x5UsUZ9x2AjhQ8sGQ3+m7xfFX1Mx3r3tt60kNvmRumwgZKeXU0+Q5WnPuKg78TE6arfTX
	 o/V1Wt+RvPJz1SF5Dg2UkR/maUNhQoOMexLpgsiXk0cn9z8rE3ErkcVcUyX90gT1HVIRp
	 VD6LjD93VbMvcS0qZNGTgNNlimyQqt/c4Btv7uLfgUK/MFzQebL0QCPi+5NNm7rzn5CiQ
	 JisRaJpz/imwkr+0phH5Y75ZukivBZL4tNURuwTFU2Wl0P3Qp8XheqLo5f5v9El7GcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534884;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iiDeHLH3drIs/iPl5zCLmfVvPa8SG4fforDjH9A0Bkc=;
	b=z++lEfWf8ta0tOMc9sLsGpsv9ChFVWvXhmp+s0QnSABmQ/pUj5rVkg4Iu2HQHmeWGkFd
	 f5zWSAjvEEAHNmuds5c+tZ9S8gtd5T4BZrZk7MWqZs1cBOZu0aYNgiaWXmMljaFr7CztS
	 krpOpqE0Rrit4AaE5ELn+c055NCEsaStLadmZhkZVzjPip0FsuvOgfApcimaycVpIzGmN
	 +FRznX9zM9SKjf695KtnzwzQeK6MkRxUDTiG7uRT4DUdib05H78YuaP98ZYHtvlz2Fh74
	 upDhtsbe0l/3sFHQ4IcN1YMsrYdDTUVtvucLpY5YTymmBQxeHo1FgbC9FhZH6R3szEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rfu1e/mI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19690606A6A1;
	Thu, 17 Dec 2026 19:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rfu1e/mI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748FC1F000DA;
	Thu, 17 Dec 2026 19:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534884;
	bh=iiDeHLH3drIs/iPl5zCLmfVvPa8SG4fforDjH9A0Bkc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Rfu1e/mI4DjTpYjVGiOG5zTX3Bq8fU0Df6UhR5WCccIJ738ys2Ad5RNoTXfWuKYoq
	 7dXkoIunHn3nFUWwaIcF66temN2xz10rys219mxsTYf/XJEPYftQ5TJpM9PftI9qak
	 L81yVaeBMycgC9CJlOVxwUwA5mOLtwrZGSJF3wKjjePIGvY8OcoM3B6s0leiiI6r1F
	 Qdy2hhcqFZBJmWLWUbmm/0R3GBM5dOdJT90ohBj5zsEOuqhuBMoB1OxEdz/P+bQyIB
	 KKBDZttzWEOmy60tAfjDR/EKvhW2CkjEVMhqISHMo3OlmJIzXl/UerTYN0iy+79pbq
	 CDaBc0oU7+H7g==
Message-ID: <cbdcf056-9618-48c6-b1b0-093fc8fcdaab@kernel.org>
Date: Thu, 17 Dec 2026 20:14:40 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next 07/13] mptcp: don't charge a subflow twice when
 it joins during accept()
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-7-93da7d8d2e37@kernel.org>
 <179749012621.3147.13454481293626752962@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179749012621.3147.13454481293626752962@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 17/12/2026 07:48, netdev-bot+sashiko@kernel.org wrote:

> [Severity: Medium]
> Does this skip also drop the kmem charge for the subflow's struct sock?

(...)

> With this patch applied, does that subflow's struct sock ever get charged
> to the server's memcg?

No, but only in this tiny window: a debug delay is needed to hit it. It
was already the case for all the subflows joining after accept(). Not
worth a new version to me, and a follow-up patch is more appropriated.

> If not, the new comment ("its memory is already charged") is only true
> for socket buffer memory. kmem_cache_charge() ignores objects that are
> already charged. Could the skip path still call it, and skip only
> mem_cgroup_sk_charge()?
> 
> Subflows that join after mptcp_graft_subflows() already missed this kmem
> charge before this patch. Should the join path itself charge kmem against
> ssk->sk_memcg, for example with set_active_memcg()?

Yes, this has been reproduced, and will be done in a follow-up patch,
covering both cases.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

