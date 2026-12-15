"use client";

import {tr} from './locale'
import { useEffect, useState } from "react";
import { Search, Link2 } from "lucide-react";
import { searchService } from "./sources";
export default function Google({ initial, open }: any) {
  const [q, type] = useState(initial || ""),
    [native, set] = useState(false);
  useEffect(() => set(navigator.userAgent.includes("Kinosfera/")), []);
  return (
    <form
      className="googleBox"
      onSubmit={(e) => {
        e.preventDefault();
        if (q.trim()) searchService("Google", q);
      }}
    >
      <label className="lookup">
        <Search />
        <input
          required
          maxLength={150}
          autoFocus
          placeholder={tr("Название фильма или видео")}
          value={q}
          onChange={(e) => type(e.target.value)}
        />
      </label>
      <p>
        {native
          ? tr("Выберите в Google ссылку на YouTube, VK Видео, RUTUBE, Dailymotion или Internet Archive. Поддерживаемые ролики перейдут в комнату.")
          : tr("Поиск по видео откроется в новой вкладке. Скопируйте ссылку с видеосервиса и добавьте её здесь.")}
      </p>
      <button className="primary" disabled={!q.trim()}>
        {tr("Найти в Google ")}</button>
      <button type="button" className="new" onClick={() => open("По ссылке")}>
        <Link2 size={16} />
        {tr("Добавить найденную ссылку ")}</button>
    </form>
  );
}
