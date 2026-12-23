Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049911;
	b=QPkimw+3lgylTb+64lFYvn5EkH2iyq+9/wkn9pauMAAlISAUiz26eAKUD57LWIb3bLcZ
	 8oFT9HrDiEN/e+4VAXiAk/J/NvQV7z5vkQw8J8nOUDgburgMFbpJ1ycgFMixHDEXqcEBt
	 0JofSABEWVQYl3dgY1jBRdMUsOyK5XKA59ZHsFhFkg/Uo8P9vN6bl/PmxaDjXIFrvuj1w
	 tnrOnyt/FfQSQwb9UOVrVyIPZ9iNmtSAjRlaqSjtiWW/wIT/sdAP7vJd9VGig+hCkSyVv
	 7N8x/iaTISdNAp6O96NH0luAWJRon7/Fm2iXrafjHrSFolx/qSeuT2iWx9sjMD3uDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049911;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AV3Km4IiUmakKru8x7y6KsE4lJYmCAS8ueUFpDPgZ0A=;
	b=xwIDXLdxznHJv2Ax8yGJvcAC8FExnNFaUIWJpVdKK59jTYVBCnMauai4wP1A9im2jelj
	 9wxA6hu49cKkaFC49AKfLqEENOmQ/gkfVmdvoSIr6+QF/N0ifOD9RfE6iYXJdFktoCQ0r
	 sUDoDctYlBAK+x5l2yZZwszVVYbrGSJvBsJZWgm6CU2wSSXn9n9omFpsf/xnQqz9nD2Ou
	 DsiWPJP1Mz2SXq1QVTgHf6d75Zj/tJ1u2OQzRoDmJXUnJRCQBSTb0P8sHAKrKk6VFL5Jw
	 kNDXY77wzusb2YADKv2aP9amBZQSg010T1FZNr8Uf98aiDbeOmzif45vSiAHPU5VvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epGsyzwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F718606A33B;
	Wed, 23 Dec 2026 18:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epGsyzwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF831F000D9;
	Wed, 23 Dec 2026 18:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049910;
	bh=AV3Km4IiUmakKru8x7y6KsE4lJYmCAS8ueUFpDPgZ0A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=epGsyzwnhucDV0r54m+RA+G9UFeM2dvxM+IdKVaxamUqhinw4M2jxIEg49j5GKqbB
	 jntsk1MrI9xdQPcu+ArJQp0Ey5ROVbe5a3qlZS8wI9jnz/MGY15nQyYdOkhqhEZazS
	 9yRa3U+1gMfI3wQ3tWCjMk7spTMBFb0JvjeKQqrUOc1N/W4BJS1wT9/qd4T5aH7Sw6
	 aPnJDfqklYnY4s1kyX5nnT88kjY8sdikPjGVDcuh6dWgyk2AnQ5WCc4W1SiDUNsQmE
	 UTyKw4A6M6/O24vM/pf2RBTbO1PwlXIEHylhSM7x55tA9WPSPijE+tZ+KOvxacbIQN
	 kzy8NTBNDmtvg==
Message-ID: <cb746273-a7e9-4b73-be62-4b699df7b570@kernel.org>
Date: Wed, 23 Dec 2026 19:18:27 +0100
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
Subject: Re: [PATCH net v6 0/4] mptcp: token hash ordering, token 0 and
 recycled sockets
Content-Language: fr
To: Hang Nan <2122295973@qq.com>
Cc: mptcp@lists.linux.dev, netdev@vger.kernel.org,
 Mat Martineau <martineau@kernel.org>
References: <tencent_90D9A4C3956D5EECDAD711A73E9121057F0A@qq.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <tencent_90D9A4C3956D5EECDAD711A73E9121057F0A@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Hang Nan,

On 23/12/2026 17:48, Hang Nan wrote:
> This series restores acquire ordering for the mptcp token lookup, drops
> sockets that are no longer on the token chain, and refuses lookups for
> token 0.

Thank you for the v6, but like with the previous version, the patches
you sent are not linked to the cover-letter, see the In-Reply-To
pointing to a different Message-ID than the cover-letter. Your messages
ID are probably modified when sent. You need to fix that before sending
any new series because that mess up different things. (You might need to
use another email address.)

pw-bot: cr


While at it, someone else sent the same patch as your patch 1/4:

https://lore.kernel.org/179790806013.1290947.14951420235894334852@otcaix.iscas.ac.cn

Exceptionally, and because I didn't get any news from you for more than
a month, I imported your remaining patches from v5 on my side. I already
worked on a new version (keeping you as author for these 2 patches), and
I have a different fix for the new patch you added (taking into account
a gap on weakly ordered CPUs). Is it fine if I continue like that?

(Also, I think your 4/4 is wrong: the token 0 check is now in
mptcp_token_exists(), not in mptcp_token_get_sock() as in the v5.)

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

